'' A pointer where text is wanted: fbc's 181 assigned and 24 as an initialiser, error by error.
type T : a as string : b as long : end type
type H : z as zstring * 8 : w as wstring * 8 : f as string * 8 : end type
dim shared zp as zstring ptr, wp as wstring ptr, lp as long ptr, ap as any ptr
dim shared s as string, a( 0 to 1 ) as string, x as T, y as H, z as zstring * 8
dim pp as sub( )
s = zp
s = wp
s = lp
s = ap
s = pp
s = @z
a( 1 ) = zp
x.a = zp
y.z = lp
y.w = ap
y.f = zp
function f1( ) as string
	return zp
end function
function f2( ) as string
	function = lp
end function
function f3( ) byref as string
	return zp
end function
sub ok( byref q as zstring, byval p as zstring ptr ) : print q; *p : end sub
s = *zp
s = "x"
s = str( zp )
ok( zp, s )
