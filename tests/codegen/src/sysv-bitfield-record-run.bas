'' Linux x86-64: a procedure that takes or gives a record with bit-fields, called through a type
'' that names the registers the C convention uses for it. Each side reads what the other wrote.
type BlockHead
    p as longint
    n as ulong
    kind : 8 as ulong
    cap : 24 as ulong
end type
type Mixed
    n as long
    a : 20 as long
    b : 12 as long
    d as double
end type
type Two
    lo as longint
    hi as longint
end type

function takeBlock cdecl ( byval b as BlockHead, byval k as longint ) as longint
    return b.p * 10000 + b.n * 1000 + b.kind * 100 + b.cap * 10 + k
end function
function takeMixed cdecl ( byval m as Mixed, byval k as longint ) as longint
    return m.n * 10000 + m.a * 1000 + m.b * 100 + m.d * 20 + k
end function
function makeBlock cdecl ( byval k as longint ) as BlockHead
    dim as BlockHead b
    b.p = k : b.n = 2 : b.kind = 3 : b.cap = 4
    return b
end function

type TwoInts as function cdecl ( byval lo as longint, byval hi as longint, byval k as longint ) as longint
type IntDouble as function cdecl ( byval lo as longint, byval d as double, byval k as longint ) as longint
type GiveTwo as function cdecl ( byval k as longint ) as Two

dim as any ptr raw = @takeBlock
dim as TwoInts f = raw
print f( 1, 2ll + (3ll shl 32) + (4ll shl 40), 5 )
raw = @takeMixed
dim as IntDouble g = raw
print g( 1ll + (2ll shl 32) + (3ll shl 52), 2.0, 5 )
raw = @makeBlock
dim as GiveTwo h = raw
dim as Two r = h( 7 )
print r.lo; " "; hex( r.hi )
'' ...and between two of its own kind, as before
print takeBlock( makeBlock( 1 ), 5 )
