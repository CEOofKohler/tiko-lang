type B
    x as integer
    declare function M( ) as integer
    declare static function S( ) as integer
    declare property V( ) as integer
end type
function B.M( ) as integer : return 1 : end function
function B.S( ) as integer : return 1 : end function
property B.V( ) as integer : return x : end property
sub F( ) : end sub
function G( ) as integer : return 1 : end function
function H( a as integer ) byref as integer : static s as integer : return s : end function
dim v as B, p as any ptr
p = @( F )
p = @( G )
p = @( ( G ) )
p = varptr( G )
p = @( B.S )
p = @( B.M )
p = @( B.V )
p = @( v.V )
p = @( H )
p = @F( 3 )
p = @H( 3 )
p = @B.S( 3 )
p = procptr( F( 3 ) )
p = @F : p = @F( ) : p = @B.M( ) : p = @B.V( ) : p = @( p )
