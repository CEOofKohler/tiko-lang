'' A call through 'cptr( typeof( q ), p )' with an argument left out takes q's own default.
function g( byval a as long, byval b as long = 5 ) as long : return a * 100 + b : end function
namespace N
dim q as function( byval as long, byval as long = 3 ) as long
type PT as function( byval as long, byval as long = 4 ) as long
end namespace
type R
    k as long
    q as function( byval as long, byval as long = 6 ) as long
end type
type PT as function( byval as long, byval as long = 7 ) as long

dim p as any ptr = @g
dim q as function( byval as long, byval as long = 2 ) as long
dim v as R
print cptr( typeof( q ), p )( 1 )
print cptr( typeof( (q) ), p )( 2 )
print cptr( typeof( N.q ), p )( 3 )
print cptr( N.PT, p )( 4 )
print cptr( typeof( R.q ), p )( 5 )
print cptr( typeof( v.q ), p )( 6 )
print cptr( typeof( PT ), p )( 7 )
print cast( typeof( q ), p )( 8 )
dim y as typeof( N.q ) = p
print y( 9 )
sub s( byval z as function( byval as long, byval as long = 8 ) as long, byval p as any ptr )
    print cptr( typeof( z ), p )( 10 )
    dim q as function( byval as long, byval as long = 9 ) as long
    print cptr( typeof( q ), p )( 11 )
end sub
s( p, p )
