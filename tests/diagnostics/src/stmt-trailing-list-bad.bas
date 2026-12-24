'' See ../stmt-trailing-list-bad.test.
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
left( s, 1 ), 5
right( s, 1 ), 5
g( 1, 2 ), 5
g( ), 5
x.n( 1, 2 ), 5
instr( s, "a" ), 5
(s), 5
(g( 1 )), 5
len( s ), 5
str( i ), 5
chr( 65 ), 5
cint( i ), 5
val( s ), 5
space( 2 ), 5
strptr( s ), 5
g( 1 ), 5
x.n( 1 ), 5
hex( i ), 5
