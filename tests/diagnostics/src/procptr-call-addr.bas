'' '@' over a call through a pointer, and over a method named through its type.
type B
    x as long
    fp as function( ) as long
    declare function F( ) as long
    declare function F2( a as long ) as long
    declare function R( ) byref as long
end type
function B.F( ) as long : return x : end function
function B.F2( a as long ) as long : return x : end function
function B.R( ) byref as long : return x : end function
function GF( ) as long : return 1 : end function
function GR( ) byref as long : static q as long : return q : end function
sub GS( ) : end sub

dim o as B, fp as function( ) as long = @GF, a( 1 ) as function( ) as long
dim fr as function( ) byref as long = @GR, p as any ptr
p = @fp( )                          '' 24
p = @o.fp( )                        '' 24
p = @a( 0 )( )                      '' 24
p = varptr( fp( ) )                 '' 24
p = @( fp( ) )                      '' 24
with o
    p = @.fp( )                     '' 24
end with
'' The address of the answer, or of the procedure itself.
p = @fr( ) : p = varptr( fr( ) ) : p = @fp : p = @fr
p = @B.F( ) : p = @B.F2( ) : p = @B.R( ) : p = procptr( B.F( ) ) : p = @GS( )
