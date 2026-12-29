'' What inc/crt/pthread.bi says of Android's C library (bionic) where that differs from glibc:
'' sizes and values from bionic's pthread.h and pthread_types.h. Checked for the target, not run.
#include once "crt/pthread.bi"

#macro want( what, n )
    #if (what) <> (n)
        #error want n: what
    #endif
#endmacro

'' An enum's value as a size, which '#if' can ask for: the value + 1 bytes.
type ExplicitSched_
    as ubyte b( 0 to PTHREAD_EXPLICIT_SCHED )
end type
type InheritSched_
    as ubyte b( 0 to PTHREAD_INHERIT_SCHED )
end type
type WriterNonrecursive_
    as ubyte b( 0 to PTHREAD_RWLOCK_PREFER_WRITER_NONRECURSIVE_NP )
end type

'' one 64-bit word
want( sizeof( pthread_spinlock_t ), 8 )
'' PTHREAD_EXPLICIT_SCHED is 0 and PTHREAD_INHERIT_SCHED is 1
want( sizeof( ExplicitSched_ ), 1 )
want( sizeof( InheritSched_ ), 2 )
'' PTHREAD_RWLOCK_PREFER_WRITER_NONRECURSIVE_NP is 1
want( sizeof( WriterNonrecursive_ ), 2 )
