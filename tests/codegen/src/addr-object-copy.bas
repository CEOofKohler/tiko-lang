'' A copy of a bare 'object' copies nothing, and the calls in both its sides are made all the
'' same, the target's first.
type Child extends object
end type
dim shared o( 0 to 1 ) as object
dim shared y( any ) as object
dim shared k( 0 to 1 ) as Child
dim shared trace as string
function F( byval v as long ) as long : trace &= v : return 0 : end function
function Make( ) as object : trace &= "m" : dim q as object : return q : end function
sub Show( byref what as string ) : print what; " "; trace : trace = "" : end sub

redim y( 0 to 1 )
dim x as object
dim p as object ptr = @x
o( F( 1 ) ) = x                     : Show( "target" )
x = o( F( 1 ) )                     : Show( "source" )
o( F( 1 ) ) = o( F( 2 ) )           : Show( "both" )
y( F( 1 ) ) = y( F( 2 ) )           : Show( "dynamic" )
p[ F( 1 ) ] = p[ F( 2 ) ]           : Show( "pointer" )
o( F( 1 ) ) = Make( )                 : Show( "function" )
cast( object, k( F( 1 ) ) ) = o( F( 2 ) ) : Show( "cast" )
