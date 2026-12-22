'' '@T.F( )' is '@T.F', and a byref function's address reaches a generic.
type B
    x as long
    declare constructor( v as long )
    declare function F( a as long ) as long
    declare function R( ) byref as long
end type
constructor B( v as long ) : x = v : end constructor
function B.F( a as long ) as long : return x * a : end function
function B.R( ) byref as long : return x : end function
namespace N
    type C
        y as long
        declare function G( ) as long
    end type
    function C.G( ) as long : return y + 1 : end function
end namespace
dim shared g as long = 9
function GR( ) byref as long : return g : end function
function GV( a as long ) as long : return a + 1 : end function
sub ga( of T )( f as T )
    print sizeof( f );
    #print typeof( f )
    f( ) = f( ) + 1
end sub
sub gv1( of T )( f as T )
    print f( 4 )
end sub

dim o as B = B( 6 ), c as N.C
c.y = 20
dim pf as function( byref as B, as long ) as long = @B.F( )
dim pr as function( byref as B ) byref as long = @B.R( )
dim pg as function( byref as N.C ) as long = @N.C.G( )
print pf( o, 7 )
pr( o ) = 8
print o.x, pg( c )
print cbool( @B.F( ) = @B.F ), cbool( procptr( B.F( ) ) = @B.F )
ga( @GR )
print g
var v = @GR
ga( v )
print g
gv1( @GV )
