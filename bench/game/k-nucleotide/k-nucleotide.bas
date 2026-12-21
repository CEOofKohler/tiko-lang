'' k-nucleotide: count every k-nucleotide of the third sequence, k = 1 2 3 4 6 12 18.

#include once "crt/stdio.bi"
#include once "crt/stdlib.bi"
#include once "crt/string.bi"
#ifdef __FB_WIN32__
#include once "crt/io.bi"
#include once "crt/fcntl.bi"
#endif

'' FreeBASIC has no map: C's minimal open-addressing table, linear probing,
'' power-of-two capacity, grown at a load factor of 3/4. Key 0 is a valid
'' k-mer (all A), so occupancy is a separate flag.
type Slot
    as ulongint key
    as ulong count
    as ulong used
end type

type Table
    as Slot ptr slots
    as uinteger cap, size
end type

function SlotOf( byval key as ulongint, byval cap as uinteger ) as uinteger
    return cuint( ( key * &h9E3779B97F4A7C15ull ) shr 32 ) and ( cap - 1 )
end function

sub TableInit( byref t as Table, byval cap as uinteger )
    t.slots = callocate( cap, sizeof( Slot ) )
    t.cap = cap
    t.size = 0
end sub

sub TableGrow( byref t as Table )
    dim as Table bigger
    TableInit( bigger, t.cap * 2 )
    for i as uinteger = 0 to t.cap - 1
        if t.slots[i].used = 0 then
            continue for
        end if
        dim as uinteger j = SlotOf( t.slots[i].key, bigger.cap )
        do while bigger.slots[j].used
            j = ( j + 1 ) and ( bigger.cap - 1 )
        loop
        bigger.slots[j] = t.slots[i]
    next
    bigger.size = t.size
    deallocate( t.slots )
    t = bigger
end sub

sub TableAdd( byref t as Table, byval key as ulongint )
    dim as uinteger i = SlotOf( key, t.cap )
    do while t.slots[i].used
        if t.slots[i].key = key then
            t.slots[i].count += 1
            exit sub
        end if
        i = ( i + 1 ) and ( t.cap - 1 )
    loop
    t.slots[i].key = key
    t.slots[i].count = 1
    t.slots[i].used = 1
    t.size += 1
    if t.size * 4 > t.cap * 3 then
        TableGrow( t )
    end if
end sub

function TableGet( byref t as const Table, byval key as ulongint ) as ulong
    dim as uinteger i = SlotOf( key, t.cap )
    do while t.slots[i].used
        if t.slots[i].key = key then
            return t.slots[i].count
        end if
        i = ( i + 1 ) and ( t.cap - 1 )
    loop
    return 0
end function

function CodeOf( byval c as ubyte ) as ulongint
    select case as const c
    case asc( "A" ) : return 0
    case asc( "C" ) : return 1
    case asc( "G" ) : return 2
    case else : return 3
    end select
end function

sub CountAll( byref t as Table, byval seq as const ubyte ptr, byval length as uinteger, byval k as long )
    dim as ulongint mask = iif( k = 32, not 0ull, ( 1ull shl ( 2 * k ) ) - 1 )
    dim as ulongint key = 0
    for i as long = 0 to k - 2
        key = ( key shl 2 ) or CodeOf( seq[i] )
    next
    for i as uinteger = k - 1 to length - 1
        key = ( ( key shl 2 ) or CodeOf( seq[i] ) ) and mask
        TableAdd( t, key )
    next
end sub

type Entry
    as ulongint key
    as ulong count
end type

function ByCountThenKey cdecl( byval a as const any ptr, byval b as const any ptr ) as long
    dim as const Entry ptr x = a, y = b
    if x->count <> y->count then
        return iif( x->count < y->count, 1, -1 )
    end if
    if x->key < y->key then
        return -1
    end if
    return iif( x->key > y->key, 1, 0 )
end function

sub WriteFrequencies( byval seq as const ubyte ptr, byval length as uinteger, byval k as long )
    dim as string letters = "ACGT"
    dim as Table t
    TableInit( t, 64 )
    CountAll( t, seq, length, k )
    dim as Entry ptr e = allocate( t.size * sizeof( Entry ) )
    dim as uinteger n = 0
    for i as uinteger = 0 to t.cap - 1
        if t.slots[i].used then
            e[n].key = t.slots[i].key
            e[n].count = t.slots[i].count
            n += 1
        end if
    next
    qsort( e, n, sizeof( Entry ), @ByCountThenKey )
    dim as uinteger total = length - k + 1
    dim as zstring * 33 nm
    for i as uinteger = 0 to n - 1
        for j as long = 0 to k - 1
            nm[j] = letters[( e[i].key shr ( 2 * ( k - 1 - j ) ) ) and 3]
        next
        nm[k] = 0
        printf( !"%s %.3f\n", @nm, 100.0 * e[i].count / total )
    next
    printf( !"\n" )
    deallocate( e )
    deallocate( t.slots )
end sub

sub WriteCount( byval seq as const ubyte ptr, byval length as uinteger, byref frag as const string )
    dim as long k = len( frag )
    dim as Table t
    TableInit( t, 64 )
    CountAll( t, seq, length, k )
    dim as ulongint key = 0
    for i as long = 0 to k - 1
        key = ( key shl 2 ) or CodeOf( frag[i] )
    next
    printf( !"%u\t%s\n", TableGet( t, key ), strptr( frag ) )
    deallocate( t.slots )
end sub

function ReadAll( byval f as FILE ptr, byref length as uinteger ) as ubyte ptr
    dim as uinteger cap = 1 shl 20, n = 0
    dim as ubyte ptr buf = allocate( cap )
    do
        if n = cap then
            cap *= 2
            buf = reallocate( buf, cap )
        end if
        dim as uinteger got = fread( buf + n, 1, cap - n, f )
        if got = 0 then
            exit do
        end if
        n += got
    loop
    length = n
    return buf
end function

#ifdef __FB_WIN32__
_setmode( _fileno( stdin ), _O_BINARY )
_setmode( _fileno( stdout ), _O_BINARY )
#endif

dim as uinteger length
dim as ubyte ptr text = ReadAll( stdin, length )
'' the sequence after the ">THREE" header line, upper-cased, newlines dropped
dim as uinteger i = 0
do
    if length - i >= 6 andalso memcmp( text + i, @">THREE", 6 ) = 0 then
        exit do
    end if
    do while text[i] <> 10
        i += 1
    loop
    i += 1
loop
do while text[i] <> 10
    i += 1
loop
i += 1
dim as uinteger n = 0
do while i < length
    if text[i] <> 10 then
        text[n] = text[i] and not &h20
        n += 1
    end if
    i += 1
loop

WriteFrequencies( text, n, 1 )
WriteFrequencies( text, n, 2 )
WriteCount( text, n, "GGT" )
WriteCount( text, n, "GGTA" )
WriteCount( text, n, "GGTATT" )
WriteCount( text, n, "GGTATTTTAATT" )
WriteCount( text, n, "GGTATTTTAATTTATAGT" )
deallocate( text )
