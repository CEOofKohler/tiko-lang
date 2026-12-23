'' See ../index-value-bad.test.
type T
	n as long
	s as string
	ar( 0 to 3 ) as long
	declare property ps( ) as string
	declare property byval_( ) as long
	declare function m( ) as long
	declare function i2( byval k as long ) as string
end type
property T.ps( ) as string : return s : end property
property T.byval_( ) as long : return n : end property
function T.m( ) as long : return n : end function
function T.i2( byval k as long ) as string : return s : end function
function f( ) as long : return 3 : end function
function g( ) as string : return "ab" : end function
function pr( byval a as long ) as long : return a : end function
sub su( ) : end sub
dim t1 as T, z as long, i as integer, d as double, s as string, w as wstring * 9, b as boolean, l as ulongint
left( s, 1 )[ 0 ] = 66
print right( s, 1 )[ 0 ]
g[ 0 ] = 66
print g( )[ 0 ]
print t1.ps[ 0 ]
print t1.i2( 1 )[ 0 ]
erase z
erase s
erase t1.ar( 1 )
erase f
print *strptr( g( ) )
print *strptr( left( s, 1 ) )
