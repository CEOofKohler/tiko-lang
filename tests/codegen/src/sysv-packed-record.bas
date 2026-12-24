'' SysV x86-64: by-value records declared with 'field = N', each with the class the psABI
'' gives it.
type Msg field = 1      '' MEMORY: value is at byte 1
    tag as ubyte
    value as long
end type
type Loose field = 4    '' MEMORY: d is at byte 4
    a as long
    d as double
end type
type Plain
    v as long
end type
type Around field = 1   '' MEMORY: the long inside p is at byte 1
    tag as ubyte
    p as Plain
end type
type Row field = 1      '' MEMORY: an array of shorts at byte 1
    tag as ubyte
    v(0 to 2) as short
end type
type Tight field = 1    '' INTEGER: packed, and every field at its alignment all the same
    value as long
    tag as ubyte
end type
type Bits field = 1     '' INTEGER: b starts at byte 1, and a bit-field may
    a : 4 as ubyte
    b : 20 as ulong
end type

extern "C"
declare function takeMsg( byval m as Msg, byval k as longint ) as longint
declare function makeMsg( byval k as longint ) as Msg
declare function takeLoose( byval l as Loose, byval k as longint ) as longint
declare function takeAround( byval a as Around, byval k as longint ) as longint
declare function takeRow( byval r as Row, byval k as longint ) as longint
declare function takeTight( byval t as Tight, byval k as longint ) as longint
declare function takeBits( byval b as Bits, byval k as longint ) as longint
end extern

'' The definition side decides the same way.
function mymsg cdecl ( byval m as Msg, byval k as longint ) as longint
    return m.value + m.tag + k
end function

dim as Msg m = makeMsg( 1 )
dim as Loose l
dim as Around a
dim as Row r
dim as Tight t
dim as Bits b
print takeMsg( m, 1 ); takeLoose( l, 2 ); takeAround( a, 3 ); takeRow( r, 4 )
print takeTight( t, 5 ); takeBits( b, 6 ); mymsg( m, 7 )
