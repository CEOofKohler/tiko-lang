type U
    k as long
end type
function g( byval a as long ) as long : return a : end function
function s( byval a as long ) as string : return "ab" : end function
function r( byval a as long ) as U : return type<U>( a ) : end function
type PT as function( byval as long, byval as long = 5 ) as long
dim p as any ptr = @g, x as long, i as integer, t as string, w as U
data 1, 2, 3
swap cptr( PT, p )( 4 ), x
swap x, g( 4 )
swap r( 4 ), w
read g( 4 )
input g( 4 )
line input s( 4 )
lset s( 4 ), t
rset s( 4 ), t
get #1, , g( 4 )
mid( s( 4 ), 1, 1 ) = "z"
s( 4 )[ 0 ] = 65
swap abs( i ), i
swap i, i + 1
swap iif( x, i, i ), i
read len( t )
input x + 1
line input left( t, 1 )
lset ucase( t ), t
