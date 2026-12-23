function f( byval a as long, byval b as long ) as long : return a + b : end function
sub s( byval a as long ) : print a : end sub
sub v overload( ) : end sub
sub v( byval a as long ) : end sub
type pt as function( byval as long, byval as long ) as long
type ps as sub( byval as long )
dim q as pt = @f, z as ps = @s
print cptr( pt, q )( 1 )
cptr( ps, z )( )
dim x as long = cptr( ps, z )( 1 )
q( 1, 2 ) = 5
cptr( pt, q )( 1, 2 ) = 5
dim byref r as long = cptr( pt, q )( 1, 2 )
var a = procptr( v, sub( byval as double ) )
var b = procptr( s, sub( ) )
var c = procptr( reset, sub( byval as double ) )
