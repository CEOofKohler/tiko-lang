'' See ../write-value-bad.test.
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
read f
input t1.byval_
line input t1.ps
lset g, "a"
rset t1.ps, "a"
mid( t1.ps, 1, 1 ) = "a"
mid( left( s, 1 ), 1, 1 ) = "z"
left( s, 1 ) = "z"
trim( s ) = "z"
ucase( s ) = "z"
chr( 65 ) = "z"
str( i ) = "z"
len( s ) = 5
( z + 1 ) = 5
