type U8 as ustring * 8
type W8 as wstring * 8
type T
    as U8 u
    declare property p( ) byref as U8
end type
property T.p( ) byref as U8 : return this.u : end property
dim shared as U8 g
g = "abc"
function f( ) byref as U8 : return g : end function
sub q( byref r as U8 ) : print sizeof( r ); len( r ) : end sub
dim as T t1
dim byref r as U8 = g
dim byref rt as T = t1
dim as U8 ptr p = @g
dim as W8 w
dim byref rw as W8 = w
dim as ustring * 8 a( 3 )
'' the variable, its type, a field and an element: 16
print sizeof( g ); sizeof( U8 ); sizeof( ustring * 8 ); sizeof( t1.u ); sizeof( rt.u ); sizeof( a( 1 ) ); sizeof( *@g )
'' through a reference or a pointer: one unit, 2; and a wstring's, 2 on Windows and 4 on Linux
print sizeof( r ); sizeof( f( ) ); sizeof( t1.p ); sizeof( *p ); sizeof( p[ 0 ] ); sizeof( rw )
q( g )
