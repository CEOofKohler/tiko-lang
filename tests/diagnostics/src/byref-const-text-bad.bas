'' See ../byref-const-text-bad.test.
sub rs( byref a as string ) : a += "!" : end sub
sub rz( byref a as zstring ) : a[ 0 ] = 90 : end sub
sub rw( byref a as wstring ) : a[ 0 ] = 90 : end sub
sub rc( byref a as const string ) : end sub
type T
	as const string f = "q"
	as string g = "r"
end type
dim as const string ks = str( val( "4" ) )
dim as const zstring * 5 kz = str( val( "4" ) )
dim as const wstring * 5 kw = wstr( val( "4" ) )
const lit = "x"
dim as T v
rs( str( ks ) )
rs str( ks )
rs( str( str( ks ) ) )
rs( ( ks ) )
rz( str( kz ) )
rw( wstr( kw ) )
rs( str( v.f ) )
rs( str( v.g ) )
rs( cast( string, ks ) )
rs( str( lit ) )
rs( str( 5 ) )
rs( str( kz ) & "" )
