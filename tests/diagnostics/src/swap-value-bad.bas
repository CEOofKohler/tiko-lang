'' See ../swap-value-bad.test.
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
swap f, z
swap z, f
swap z, ( f )
swap su, z
swap pr, z
swap t1.m, z
swap g, s
function own( ) as long : dim a as long : swap own, a : return a : end function
function kw( ) as long : dim a as long : swap function, a : return a : end function
swap cint( z ), i
swap i, clng( i )
swap cdbl( i ), d
swap cint( cint( z ) ), i
swap cint( f( ) ), i
swap cbool( z ), b
swap str( i ), s
swap str( g( ) ), s
swap wstr( s ), w
