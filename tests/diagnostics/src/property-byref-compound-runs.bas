type VV : x as long : declare operator let( byref n as const long ) : declare operator cast( ) as long : end type
operator VV.let( byref n as const long ) : this.x = n : end operator
operator VV.cast( ) as long : return this.x : end operator
type SS : v as string : declare operator let( byref t as const string ) : declare operator cast( ) as string : end type
operator SS.let( byref t as const string ) : this.v = t : end operator
operator SS.cast( ) as string : return this.v : end operator
dim shared as long cnt
type CC extends object
    as VV v, a( 3 )
    as SS s
    as short ptr q
    declare virtual property p( ) byref as VV
    declare property i( n as long ) byref as VV
    declare property t( ) byref as SS
    declare property r( ) byref as short ptr
    declare sub m( )
end type
property CC.p( ) byref as VV : cnt += 1 : return this.v : end property
property CC.i( n as long ) byref as VV : cnt += 1 : return this.a( n ) : end property
property CC.t( ) byref as SS : cnt += 1 : return this.s : end property
property CC.r( ) byref as short ptr : cnt += 1 : return this.q : end property
sub CC.m( ) : p += 1 : this.p += 1 : end sub
type DD extends CC : w as VV : declare virtual property p( ) byref as VV : end type
property DD.p( ) byref as VV : cnt += 10 : return this.w : end property
function f( n as long ) as long : cnt += 100 : return n : end function
dim as CC k : dim as DD d1 : dim as CC ptr h = @d1
k.p += 3 : k.p -= 1 : k.p *= 5 : k.m( ) : print k.v.x; cnt
h->p += 3 : print d1.v.x; d1.w.x; cnt
k.i( f( 2 ) ) += f( 3 ) : k.i( 1 ) -= 1 : print k.a( 2 ).x; k.a( 1 ).x; cnt
k.s.v = "x" : k.t += "a" : k.t &= 5 : k.t &= "b" & str( 6 ) : print k.s.v; cnt
k.r += 3 : k.r -= 1 : print cint( k.q ); cnt
