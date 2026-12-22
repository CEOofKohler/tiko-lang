type P1 : x as long : y as long : end type
type D1 extends P1 : z as long : end type
type W : a as long : x as P1 : d as D1 : arr( 0 to 2 ) as P1 : p as P1 ptr : end type
type S1 : s as string : end type
type WS : t as S1 : end type
dim as W wp : wp.x.x = 42 : wp.x.y = 43 : wp.d.y = 5 : wp.arr(1).y = 6
function mk( byref w as W ) as P1 : return type<P1>( w.x ) : end function
function mk2( byref w as W ) as P1 : return w.x : end function
print mk( wp ).y, mk2( wp ).y
print type<P1>( wp.d ).y
print type<P1>( wp.arr(1) ).y
dim as long i = 1
print type<P1>( wp.arr(i) ).y
dim as P1 a( 0 to 1 ) = { type<P1>( wp.x ), type<P1>( wp.arr(1) ) } : print a(0).y, a(1).y
dim as W w2 = type<W>( wp ) : print w2.x.y
wp.p = @a(1)
print type<P1>( *wp.p ).y
dim as WS ws : ws.t.s = "hi"
dim as S1 q = type<S1>( ws.t ) : ws.t.s = "no" : print q.s
var v = type<P1>( wp.x ) : print v.y
dim as P1 ptr np = new P1( wp.x ) : print np->y : delete np
with wp
 dim as P1 r = type<P1>.x
 print r.x, r.y
 print type<P1>( .x ).y
end with
sub S( byval b as P1 ) : print b.y : end sub
S( type<P1>( wp.x ) )
v = type<P1>( wp.p[0] ) : print v.y
