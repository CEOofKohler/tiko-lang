'' SysV x86-64: by-value records with bit-fields, declared here and defined in C elsewhere. The
'' register classes beside each are what gcc and clang give the same struct.
type BlockHead          '' INTEGER, INTEGER
    p as longint
    n as ulong
    kind : 8 as ulong
    cap : 24 as ulong
end type
type Tagged             '' INTEGER, INTEGER
    p as any ptr
    size : 48 as ulongint
    tag : 16 as ulongint
end type
type Mixed              '' INTEGER, SSE: the bit-fields are in the first eight bytes only
    n as long
    a : 20 as long
    b : 12 as long
    d as double
end type
type AfterSingle        '' INTEGER: a bit-field beside a single makes their eightbyte INTEGER
    f as single
    a : 5 as long
end type
type Inner
    a : 20 as long
    b : 12 as long
end type
type Outer              '' SSE, INTEGER: the bit-fields of a field that is a record
    d as double
    n as long
    pair as Inner
end type
type Large              '' MEMORY: more than sixteen bytes
    a as longint
    b as longint
    c : 3 as long
end type

extern "C"
declare function takeBlock( byval b as BlockHead, byval k as longint ) as longint
declare function makeBlock( byval k as longint ) as BlockHead
declare function takeTagged( byval t as Tagged, byval k as longint ) as longint
declare function takeMixed( byval m as Mixed, byval k as longint ) as double
declare function makeMixed( byval k as longint ) as Mixed
declare function takeAfter( byval a as AfterSingle, byval k as longint ) as longint
declare function takeOuter( byval o as Outer, byval k as longint ) as longint
declare function takeLarge( byval l as Large, byval k as longint ) as longint
end extern

'' The definition side decides the same way.
function myblock cdecl ( byval b as BlockHead, byval k as longint ) as longint
    return b.kind + b.cap + k
end function

dim as BlockHead b = makeBlock( 1 )
dim as Tagged t
dim as Mixed m = makeMixed( 2 )
dim as AfterSingle a
dim as Outer o
dim as Large l
print takeBlock( b, 1 ); takeTagged( t, 2 ); takeMixed( m, 3 ); takeAfter( a, 4 )
print takeOuter( o, 5 ); takeLarge( l, 6 ); myblock( b, 7 )
