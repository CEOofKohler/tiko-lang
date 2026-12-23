'' A RUNTIME PROCEDURE WITH SEVERAL OVERLOADS, BY THE TYPE IT IS GIVEN TO.
type t1 as sub( )
type tc as sub( byval as const long )
type h1 as function( byval as const ubyte ) as string
type h2 as function( byval as const ulong ) as string
type h3 as function( byval as const ulong, byval as const long ) as string
type rec : f as h2 : end type
function ret( ) as h3 : return @hex : end function
sub take( byval x as h3 ) : print x( 255, 4 ) : end sub
dim a as t1 = @reset, b as tc = @reset, c as tc = procptr( reset )
var d = procptr( reset, tc )
print cptr( any ptr, a ) = cptr( any ptr, b ), b = c, b = d
dim e as h1 = @hex, f as h2 = procptr( hex ), g( 0 to 1 ) as h3 = { @hex, @hex }, r as rec
r.f = @hex
print e( 15 ), f( 255 ), g( 1 )( 255, 4 ), r.f( 65535 ), ret( )( 255, 6 )
take( @hex ) : take( iif( e( 1 ) = "1", @hex, procptr( hex ) ) )
print cptr( any ptr, e ) = cptr( any ptr, f )
dim v1 as function( byref as const string ) as double = @val
dim v2 as function( byref as const wstring ) as double = @val
print v1( "1.5" ), v2( wstr( "2.5" ) )
