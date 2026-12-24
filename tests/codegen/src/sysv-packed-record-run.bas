'' Linux x86-64: a packed record with an unaligned field is read from the stack. The seventh
'' integer of a call is the first one there, so a call that passes seven reaches the record.
type Msg field = 1
    tag as ubyte
    value as long
end type
function takeMsg cdecl ( byval m as Msg ) as longint
    return m.value * 10 + m.tag
end function
function makeMsg cdecl ( byval k as longint ) as Msg
    dim as Msg m
    m.tag = k : m.value = 12
    return m
end function

type SevenInts as function cdecl ( byval a as longint, byval b as longint, byval c as longint, _
    byval d as longint, byval e as longint, byval f as longint, byval onStack as longint ) as longint
'' ...and one that returns such a record takes the address to write it to as its first argument
type GiveMsg as function cdecl ( byval dest as Msg ptr, byval k as longint ) as Msg ptr

dim as any ptr raw = @takeMsg
dim as SevenInts f = raw
print f( 9, 9, 9, 9, 9, 9, 7ll + (12ll shl 8) )
raw = @makeMsg
dim as GiveMsg g = raw
dim as Msg r
dim as Msg ptr back = g( @r, 6 )
print iif( back = @r, "same", "OTHER" ); r.value; " "; r.tag
'' ...and between two of its own kind, as before
print takeMsg( makeMsg( 5 ) )
