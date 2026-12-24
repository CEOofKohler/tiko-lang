dim shared as string g
dim shared as string * 8 gf
dim shared as zstring * 8 gz
dim shared as wstring * 8 gw
dim shared as string ga( 0 to 2 )
type T
	as string s
	as string * 8 f
	as zstring * 8 z
	as wstring * 8 w
	declare function m( ) byref as string
	declare property p( ) byref as string
	declare function mz( ) byref as zstring
	declare operator cast( ) byref as string
	declare operator []( byval i as long ) byref as string
	declare static function sm( ) byref as string
end type
function T.m( ) byref as string : return s : end function
property T.p( ) byref as string : return s : end property
function T.mz( ) byref as zstring : return z : end function
operator T.cast( ) byref as string : return s : end operator
operator T.[]( byval i as long ) byref as string : return s : end operator
function T.sm( ) byref as string : return g : end function
function f( ) byref as string : return g : end function
function fz( ) byref as zstring : return gz : end function
function fw( ) byref as wstring : return gw : end function
function fi( byval i as long ) byref as string : return ga( i ) : end function
operator *( byref x as T ) byref as string : return x.s : end operator
dim as zstring ptr zp = @"abc"
dim as wstring ptr wp = @wstr( "abc" )
dim as any ptr ap = zp
dim as long ptr lp = 0
dim as T x
dim as T ptr px = @x
dim as function( ) byref as string pf = @f
f( ) = zp
f( ) = wp
f( ) = ap
( f( ) ) = zp
fz( ) = zp
fw( ) = wp
fi( 1 ) = zp
x.m( ) = zp
x.p = zp
( x.p ) = zp
x.mz( ) = zp
px->m( ) = zp
px->p = zp
T.sm( ) = zp
pf( ) = zp
x[ 0 ] = zp
*x = zp
f( ) = @f
f( ) = f( )
f( ) = @g
