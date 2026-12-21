'' A field list over a type that holds a dynamic array -- its own field, its base's, a field's type's
'' or a fixed array field's element type -- whichever fields the values reach. Each line is refused
'' alone by fbc 1.10.1; tiko filled the fields before the dynamic array.
type TD2 : x as long : d( any ) as long : end type
type TD3 : x as long : y as long : d( any ) as long : end type
type TB extends object : x as long : d( any ) as long : end type
type DF extends TB : y as long : end type
type W : a as long : t as TD2 : end type
type WA : a as long : t( 0 to 1 ) as TD2 : end type
type DE extends TB : declare constructor( ) : end type
dim shared g as TD2
constructor DE( )
    base( 5 )
end constructor
function f1( ) as TD2
    return type( 1 )
end function
function f2( ) as TD2
    function = type( 1 )
end function
sub s1( byval v as TD2 = ( 1 ) ) : end sub
sub Bad( )
    dim p1 as TD2 ptr = new TD2( 1 )
    dim p2 as TD3 ptr = new TD3( 1, 2 )
    dim a1 as TD2 = ( 1 )
    dim a2 as TD3 = ( 1, 2 )
    dim t1 as TD2 = type<TD2>( 1 )
    dim t2 as TD2 = type( 1 )
    a1 = type( 1 )
    dim w1 as W = ( 1 )
    dim w2 as WA ptr = new WA( 1 )
    dim d1 as DF = ( 1 )
    dim e1( 0 to 1 ) as TD2 = { ( 1 ), ( 2 ) }
end sub
'' Legal, and left alone: no list, or a copy.
sub Good( byval v as TD2 = g )
    dim p as TD2 ptr = new TD2( )
    dim q as WA ptr = new WA( )
    dim a as TD2 = type<TD2>( )
    dim b as TD2 = ( g )
    dim c as TD2 = type( g )
    dim r as TD2 ptr = new TD2( g )
    a = type( g )
end sub
