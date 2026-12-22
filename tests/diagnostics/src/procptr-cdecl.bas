'' CDECL in a procedure type is text only: '#print typeof' and '#if typeof', never a match.
type TD as function cdecl( as long ) as long
type T0 as function( as long ) as long
type R1
    m as TD
    n as sub cdecl( ) ptr
    declare function G( ) as TD
    declare static function S cdecl( ) as long
    declare sub V cdecl( a as long )
end type
function R1.G( ) as TD : return 0 : end function
function R1.S cdecl( ) as long : return 0 : end function
sub R1.V cdecl( a as long ) : end sub
function fc cdecl( a as long ) as long : return a : end function
function f0( a as long ) as long : return a : end function
function fsc stdcall( a as long ) as long : return a : end function
declare function fd cdecl( a as TD, byref b as TD, byval c as sub( ) ) as TD
extern "c"
    declare sub ed( p as sub( ) )
    dim shared ee as sub( )
end extern
dim c as TD, d as T0, r as R1, a( 0 to 2 ) as TD, pp as TD ptr = @c
var v = @fc
#print typeof( TD )
#print typeof( c )
#print typeof( d )
#print typeof( @fc )
#print typeof( @f0 )
#print typeof( @fsc )
#print typeof( @fd )
#print typeof( r.m )
#print typeof( r.n )
#print typeof( r.G( ) )
#print typeof( @R1.S )
#print typeof( @R1.V )
#print typeof( @ed )
#print typeof( ee )
#print typeof( a )
#print typeof( pp )
#print typeof( pp[0] )
#print typeof( v )
#print typeof( cptr( TD, 0 ) )
#print typeof( sub stdcall( ) )
#print typeof( c( 1 ) )
#if typeof( TD ) = "FUNCTION CDECL(AS LONG) AS LONG"
#print the if form says cdecl
#endif
'' fbc 1.20 matches the two without a warning (1.10.1: 4 or 3, and 42), and takes the overload.
sub ow overload( p as TD ) : end sub
sub ow( p as long ) : end sub
sub oz( byref p as T0 ) : end sub
c = @f0 : c = d : d = @fc : pp = @d
ow( d ) : ow( @f0 ) : ow( c ) : oz( c )
