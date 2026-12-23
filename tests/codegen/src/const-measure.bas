'' 'v', 'a' and 'F' are only measured in every constant below, never read.
type T3
    a as long
    b as double
end type
type W2
    x as long
end type
operator len( byref o as W2 ) as integer
    return 77
end operator
dim shared v as long
dim shared d as double
dim shared w as wstring * 10
dim shared z as zstring * 12
dim shared r as T3
dim shared a( 2 to 6 ) as long
dim shared m( 1 to 2, 3 to 8 ) as short
declare sub F( )
declare function G( ) as short

'' the two reported lines
dim shared x1 as integer = iif( sizeof( v ) = 4, 5, 6 )
dim shared x2 as uinteger = len( cuint( @F ) )
print x1; x2

'' shared
dim shared s1 as integer = sizeof( v )
dim shared s2 as integer = len( @v )
dim shared s3 as integer = sizeof( cuint( @F ) )
dim shared s4 as integer = sizeof( G( ) )
dim shared s5 as integer = sizeof( z ) + 1
dim shared s6 as integer = sizeof( v + d ) * 3
dim shared s7 as integer = sizeof( r.b ) + sizeof( a( 3 ) ) + sizeof( a )
dim shared s8 as integer = sizeof( typeof( v ) )
dim shared s9 as integer = offsetof( T3, b )
print s1; s2; s3; s4; s5; s6; s7; s8; s9
dim shared t1 as integer = lbound( a )
dim shared t2 as integer = ubound( m, 2 )
dim shared t3 as integer = ubound( m, 0 )
dim shared t4 as integer = lbound( a, 5 )
dim shared t5 as integer = ubound( a, 5 )
dim shared t6 as integer = iif( ubound( a ) = 6, iif( len( d ) = 8, 11, 12 ), 13 )
dim shared t7 as integer = iif( 0, len( cuint( @F ) ), 7 )
dim shared t8 as integer = iif( 1, 5, sizeof( v ) )
dim shared t9 as integer = ( sizeof( v ) = 4 ) and ( len( d ) > 4 )
print t1; t2; t3; t4; t5; t6; t7; t8; t9
dim shared sh as integer = sizeof( v ) shl 40
print sh
dim shared w1 as integer = sizeof( w )
print w1

'' floating and narrow targets, a true comparison
dim shared f1 as double = sizeof( v )
dim shared f2 as single = len( cuint( @F ) ) + 0.5
dim shared f3 as double = ( sizeof( v ) = 4 )
dim shared f4( 0 to 1 ) as double = { ubound( a ), iif( sizeof( v ) = 4, 1.5, 2.5 ) }
dim shared f5 as ubyte = len( @v )
print f1; f2; f3; f4( 0 ); f4( 1 ); f5

'' static, array element, record field, field default, its own bounds
sub stt( )
    static x as integer = iif( len( v ) = 4, 5, 6 )
    static y( 0 to 1 ) as uinteger = { 3, len( cuint( @F ) ) }
    static l( 1 to 3 ) as byte
    static n as integer = ubound( l )
    print x; y( 0 ); y( 1 ); n
end sub
stt( )
dim shared rr as T3 = ( sizeof( d ), ubound( a ) )
type FD
    p as integer = iif( sizeof( v ) = 4, 5, 6 )
    c as string * sizeof( v )
end type
dim shared fv as FD
dim shared fz( 1 to 4 ) as long = { 7, ubound( fz ), lbound( fz ), 9 }
print rr.a; rr.b; fv.p; len( fv.c ); fz( 2 ); fz( 3 )

'' const, enum, array bound, 'case', parameter default, string length
const K1 = iif( sizeof( v ) = 4, 5, 6 )
const K2 = len( cuint( @F ) )
enum
    E1 = sizeof( v )
    E2
    E3 = iif( len( @F ) = 8, 40, 41 )
    E4 = sizeof( double )
end enum
print K1; K2; E1; E2; E3; E4
dim shared b1( 0 to sizeof( v ) ) as byte
dim shared b2( len( cuint( @F ) ) to ubound( a ) + 4 ) as byte
print ubound( b1 ); lbound( b2 ); ubound( b2 )
select case as const 4
case sizeof( v )
    print "case 4"
case else
    print "else"
end select
sub op( byval x as integer = iif( sizeof( v ) = 4, 5, 6 ), byval y as double = len( d ) )
    print x; y
end sub
op( )
dim shared sf as string * sizeof( v )
dim shared zf as zstring * sizeof( v ) + 1
print len( sf ); sizeof( zf )

'' a constant and an enum member the base declares, read through the derived type
type Parent
    i as long
    const PC = 123
    enum PE
        one = 11
    end enum
end type
type Mid_ extends Parent
    z as long
end type
type Child extends Mid_
    k as long
end type
enum
    H1 = Child.PC
    H2
    H3 = Child.one
end enum
dim shared ha( Child.PC to 125 ) as byte
print H1; H2; H3; lbound( ha )
select case as const 123
case Child.PC
    print "case PC"
end select

sub F( )
end sub
function G( ) as short
    return 1
end function
