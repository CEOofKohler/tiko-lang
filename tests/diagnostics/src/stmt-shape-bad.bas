'' See ../stmt-shape-bad.test.
function gx( byref s as string ) as string : return s : end function
sub sx( byref s as string ) : end sub
function g( byval a as long = 0, byval b as long = 0, byval c as long = 0 ) as long : return a : end function
type T
	v as long
	declare sub m( byref s as string )
	declare sub n( byval a as long = 0, byval b as long = 0, byval c as long = 0 )
	declare function r( ) as integer
	declare static sub sm( byref s as string )
end type
sub T.m( byref s as string ) : end sub
sub T.n( byval a as long, byval b as long, byval c as long ) : end sub
sub T.sm( byref s as string ) : end sub
dim x as T, i as integer, s as string, d as double
gx( "a" ) = "z"
gx 1
gx "a" = "z"
gx( 5 ) = 5
sx 1
sx i
x.m 1
x.m( "a" ) = "z"
T.sm d
environ( "a" ) = "b"
