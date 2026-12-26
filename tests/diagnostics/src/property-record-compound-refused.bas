type VV : x as long : declare operator let( byref n as const long ) : declare operator cast( ) as long : end type
operator VV.let( byref n as const long ) : this.x = n : end operator
operator VV.cast( ) as long : return this.x : end operator
type WW : x as long : declare operator +=( n as long ) : end type
operator WW.+=( n as long ) : this.x += n : end operator
type CC extends object
    as VV v
    as WW w, a( 1 )
    declare property p( ) as VV : declare property p( byref q as const VV )
    declare property s( ) as WW : declare property s( byref q as const WW )
    declare property i( n as long ) as WW : declare property i( n as long, byref q as const WW )
    declare property r( ) byref as WW
    declare sub m( )
end type
property CC.p( ) as VV : return this.v : end property
property CC.p( byref q as const VV ) : this.v = q : end property
property CC.s( ) as WW : return this.w : end property
property CC.s( byref q as const WW ) : this.w = q : end property
property CC.i( n as long ) as WW : return this.a( n ) : end property
property CC.i( n as long, byref q as const WW ) : this.a( n ) = q : end property
property CC.r( ) byref as WW : return this.w : end property
sub CC.m( )
    this.p += 3
    this.s += 3
end sub
type DD extends CC : z as long : end type
dim shared as WW g
function f( ) as WW : return g : end function
dim as CC k : dim as DD d1 : dim as CC ptr h = @k
k.p += 3
k.p -= 3
k.p *= 3
k.p /= 3
k.p \= 3
k.p mod= 3
k.p ^= 3
k.p shl= 1
k.p shr= 1
k.p and= 3
k.p or= 3
k.p xor= 3
k.p eqv= 3
k.p imp= 3
k.p andalso= 3
k.p orelse= 3
k.p &= "a"
k.s += 3
k.i( 1 ) += 3
d1.s += 3
h->s += 3
with k
    .s += 3
end with
f( ) += 3
k.r -= 3
k.r &= "a"
