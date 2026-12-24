type P : a as long : b as longint : end type
dim shared q as byte
type Q : a as longint : b as longint : end type
function h1( of T )( byval x as T ) as long : dim p as T : return sizeof( p ) : end function
function h2( of T )( byval x as T ) as long : return sizeof( q ) : end function
function h3( of T )( byval p as T ) as long : return len( p ) : end function
print h1( of byte )( 1 ); h1( of short )( 1 )
print h2( of byte )( 1 ); h2( of short )( 1 )
print h3( of byte )( 1 ); h3( of short )( 1 )
