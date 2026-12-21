'' '#print typeof' over procedure pointers and '@' of byref calls; every text is fbc 1.10.1's.
type BTN
    x as long = 5
    declare function R( ) byref as long
    declare static function SR( ) byref as long
    declare function R2( byval a as long ) byref as long
    declare sub S( byref a as long )
end type
dim shared gx as long = 3
function BTN.R( ) byref as long : return x : end function
function BTN.SR( ) byref as long : return gx : end function
function BTN.R2( byval a as long ) byref as long : return x : end function
sub BTN.S( byref a as long ) : end sub
function GR( ) byref as long : return gx : end function
function GS( ) byref as string : static s as string : return s : end function
function VF cdecl ( byval a as long, ... ) as long : return a : end function
function PS pascal ( byval a as long, byval b as double ) as long : return a : end function
dim b as BTN
#print typeof( @b.R( ) )
#print typeof( @b.SR( ) )
#print typeof( @b.R2( 1 ) )
#print typeof( @GR( ) )
#print typeof( @(GR( )) )
#print typeof( @BTN.R )
#print typeof( @BTN.R( ) )
#print typeof( @BTN.SR )
#print typeof( @BTN.S )
#print typeof( @GR )
#print typeof( @GS )
#print typeof( @VF )
#print typeof( @PS )
dim pv as function pascal ( byval as long ) as long
#print typeof( pv )
dim pq as function cdecl ( byval as long, ... ) byref as long
#print typeof( pq )
dim pw as function( byval as function( byref as long ) byref as long ) as sub( )
#print typeof( pw )

'' '@b.R( )' is the answer's address; 'var v = @GR' calls through a byref pointer.
dim lp as long ptr = @b.R( )
*lp = 11
print b.x
lp = @b.R2( 4 )
print *lp
var v = @GR
v( ) = 9
print gx
dim p as function( ) byref as long = @GR
p( ) = 12
print gx, p( )
