'' fbatomic.bi -- atomics with memory orders: FB.MemoryOrder, FB.Atomic( of T ), the fences
''
'' docs/concurrency RFC-0001 (the memory model) and RFC-0002 (atomics), as tiko builds them
'' (claude-docs docs/tiko-comparison/HIGH-0.2.1.md §3). Every method is one call to a
'' '__tko_atomic_*' builtin, which the compiler lowers to one LLVM atomic instruction -- no
'' runtime call, no lock -- so LLVM picks 'lock xadd' on x86-64 and LSE or LL/SC on arm64.
''
''     dim as FB.Atomic( of long ) hits
''     hits.FetchAdd( 1, FB.MemoryOrder.Relaxed )       '' a statistics counter
''
''     dim as FB.Atomic( of boolean ) ready
''     data_ = 42 : ready.Store( true, FB.MemoryOrder.Release )      '' publish ...
''     if ready.Load( FB.MemoryOrder.Acquire ) then print data_      '' ... and consume
''
'' T IS AN INTEGER OF 1, 2, 4 OR 8 BYTES, A BOOLEAN OR A POINTER (RFC-0002 §2). Anything else is
'' TKO1380 at the member that uses it. No float: no target has a float read-modify-write, and
'' a CAS loop wearing the name is the surface RFC-0002 refuses. No UDT. Every tiko target is
'' 64-bit, so an 8-byte T is naturally aligned wherever it is put.
''
'' EVERY Fetch* RETURNS THE VALUE BEFORE, as C11 does (InterlockedIncrement returns the value
'' after). FetchMax and FetchMin compare as T does: signed for a signed integer, unsigned for
'' an unsigned one, a boolean or a pointer.
''
'' AN ATOMIC IS NOT COPYABLE: the copy constructor and LET are private. A copy is another
'' location, and two threads that each hold one share nothing. Pass one BYREF or by pointer.
''
'' THE ORDER MAY BE ANY EXPRESSION. A constant one is the instruction's; a variable one is a
'' switch over the five, which LLVM folds once the method is inlined at -O2. An order an
'' operation cannot have is clamped as clang clamps it: a Load never releases (Release is
'' Relaxed, AcqRel is Acquire), a Store never acquires (Acquire is Relaxed, AcqRel is Release),
'' nor does a CompareExchange's failure order. AtomicFence( Relaxed ) is no fence.
''
'' THE THREE OLDER CALLS below -- AtomicFetchAddLong, AtomicCasLong, AtomicLoadLong -- stay
'' for the code that uses them. They are tiko-rt procedures, sequentially consistent, 32-bit.

#pragma once

namespace FB

'' A compiler with the builtins says so. The pinned seed has none, and compiles this header too:
'' std/memory includes it under -mt. The test goes at the next seed bump.
#ifdef __TIKO_ATOMICS__

'' RFC-0001 §1. No Consume: every compiler makes it Acquire, and C++ has deprecated it.
enum MemoryOrder explicit
    Relaxed = 0     '' atomic, and ordered with nothing else
    Acquire = 1     '' a load: what follows stays after it, and sees what preceded the Release
    Release = 2     '' a store: what precedes it is visible to the Acquire that reads it
    AcqRel  = 3     '' a read-modify-write that is both
    SeqCst  = 4     '' AcqRel, and one total order of every SeqCst operation
end enum

type Atomic( of T )
    declare constructor( )
    declare constructor( byval initial as T )

    declare function Load( byval o as MemoryOrder = MemoryOrder.SeqCst ) as T
    declare sub      Store( byval v as T, byval o as MemoryOrder = MemoryOrder.SeqCst )
    declare function Exchange( byval v as T, byval o as MemoryOrder = MemoryOrder.SeqCst ) as T

    '' Stores 'desired' when the value is 'expected', and answers true. Otherwise answers
    '' false and leaves the value it found in 'expected', ready for the next try.
    declare function CompareExchange( byref expected as T, byval desired as T, _
                                      byval success as MemoryOrder = MemoryOrder.SeqCst, _
                                      byval failure as MemoryOrder = MemoryOrder.SeqCst ) as boolean
    '' ...and may fail even when the value is 'expected', which on arm64 saves a loop inside
    '' the loop the caller writes anyway.
    declare function CompareExchangeWeak( byref expected as T, byval desired as T, _
                                          byval success as MemoryOrder = MemoryOrder.SeqCst, _
                                          byval failure as MemoryOrder = MemoryOrder.SeqCst ) as boolean

    declare function FetchAdd( byval v as T, byval o as MemoryOrder = MemoryOrder.SeqCst ) as T
    declare function FetchSub( byval v as T, byval o as MemoryOrder = MemoryOrder.SeqCst ) as T
    declare function FetchAnd( byval v as T, byval o as MemoryOrder = MemoryOrder.SeqCst ) as T
    declare function FetchOr ( byval v as T, byval o as MemoryOrder = MemoryOrder.SeqCst ) as T
    declare function FetchXor( byval v as T, byval o as MemoryOrder = MemoryOrder.SeqCst ) as T
    declare function FetchMax( byval v as T, byval o as MemoryOrder = MemoryOrder.SeqCst ) as T
    declare function FetchMin( byval v as T, byval o as MemoryOrder = MemoryOrder.SeqCst ) as T

private:
    declare constructor( byref rhs as Atomic( of T ) )
    declare operator let( byref rhs as Atomic( of T ) )
    as T value_
end type

constructor Atomic( of T )( )
end constructor

constructor Atomic( of T )( byval initial as T )
    value_ = initial
end constructor

function Atomic( of T ).Load( byval o as MemoryOrder ) as T
    return __tko_atomic_load( @value_, o )
end function

sub Atomic( of T ).Store( byval v as T, byval o as MemoryOrder )
    __tko_atomic_store( @value_, v, o )
end sub

function Atomic( of T ).Exchange( byval v as T, byval o as MemoryOrder ) as T
    return __tko_atomic_xchg( @value_, v, o )
end function

function Atomic( of T ).CompareExchange( byref expected as T, byval desired as T, _
                                        byval success as MemoryOrder, byval failure as MemoryOrder ) as boolean
    return __tko_atomic_cas( @value_, @expected, desired, 0, success, failure )
end function

function Atomic( of T ).CompareExchangeWeak( byref expected as T, byval desired as T, _
                                            byval success as MemoryOrder, byval failure as MemoryOrder ) as boolean
    return __tko_atomic_cas( @value_, @expected, desired, 1, success, failure )
end function

function Atomic( of T ).FetchAdd( byval v as T, byval o as MemoryOrder ) as T
    return __tko_atomic_fetchadd( @value_, v, o )
end function

function Atomic( of T ).FetchSub( byval v as T, byval o as MemoryOrder ) as T
    return __tko_atomic_fetchsub( @value_, v, o )
end function

function Atomic( of T ).FetchAnd( byval v as T, byval o as MemoryOrder ) as T
    return __tko_atomic_fetchand( @value_, v, o )
end function

function Atomic( of T ).FetchOr( byval v as T, byval o as MemoryOrder ) as T
    return __tko_atomic_fetchor( @value_, v, o )
end function

function Atomic( of T ).FetchXor( byval v as T, byval o as MemoryOrder ) as T
    return __tko_atomic_fetchxor( @value_, v, o )
end function

function Atomic( of T ).FetchMax( byval v as T, byval o as MemoryOrder ) as T
    return __tko_atomic_fetchmax( @value_, v, o )
end function

function Atomic( of T ).FetchMin( byval v as T, byval o as MemoryOrder ) as T
    return __tko_atomic_fetchmin( @value_, v, o )
end function

'' A FENCE orders the plain loads and stores around it as the order says, with no location
'' of its own: Release before a relaxed store publishes, Acquire after a relaxed load consumes.
private sub AtomicFence( byval o as MemoryOrder = MemoryOrder.SeqCst )
    __tko_atomic_fence( o )
end sub

'' ...between a thread and a signal handler running on that same thread: it stops the COMPILER
'' reordering, and emits no instruction.
private sub AtomicSignalFence( byval o as MemoryOrder = MemoryOrder.SeqCst )
    __tko_atomic_signalfence( o )
end sub

#endif  '' __TIKO_ATOMICS__

'' ------------------------------------------------------------ the three older calls
''
'' EXTERN "C" is required: inside a namespace, ALIAS sets the base identifier but FreeBASIC
'' still applies namespace mangling on top of it. FBCALL is __stdcall on 32-bit Windows and
'' nothing everywhere else, so match the convention rather than fight it (from fbclaim.bi).
#ifdef __FB_WIN32__
	#ifdef __FB_64BIT__
		extern "C"
	#else
		extern "Windows"
	#endif
#else
	extern "C"
#endif

'' Adds v to *p and returns the value held BEFORE the add: pass -1 and test the result
'' against 1 for "was I the last reference?". LONG, not INTEGER: 32-bit on every target.
declare function AtomicFetchAddLong alias "fb_AtomicFetchAddLong" _
          ( byval p as long ptr, byval v as long ) as long

'' Stores 'desired' if *p equals 'expected'. Returns the value held before, so success is
'' (result = expected).
declare function AtomicCasLong alias "fb_AtomicCasLong" _
          ( byval p as long ptr, byval expected as long, byval desired as long ) as long

'' An ordered read.
declare function AtomicLoadLong alias "fb_AtomicLoadLong" _
          ( byval p as long ptr ) as long

end extern

end namespace
