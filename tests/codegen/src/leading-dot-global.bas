sub S( ) : print "s" : end sub
function F( ) as long : return 5 : end function
const C1 = 4
enum E : EA = 6 : end enum
dim shared as long x = 7
sub R( ) : dim as long x = 5 : print .x : end sub
.S( )
print .F( ); .C1; .EA; .E.EA; .len( "abc" )
.x = 8 : print x; .x
R( )
type T : v as long : end type
function g( ) as T : dim as T t1 : t1.v = 3 : return t1 : end function
dim as T a, b : a.v = 1 : b.v = 2
with iif( a.v = 1, a, b ) : print .v : end with
with type<T>( 5 ) : print .v : end with
with g( ) : print .v : end with
