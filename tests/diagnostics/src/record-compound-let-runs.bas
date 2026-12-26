type L : x as long : z as long : declare operator let( byref n as const long ) : declare operator let( s as string ) : declare operator cast( ) as long : end type
operator L.let( byref n as const long ) : this.x = n : end operator
operator L.let( s as string ) : this.x = val( s ) + 1000 : end operator
operator L.cast( ) as long : return this.x : end operator
type S : v as string : declare operator let( byref s as const string ) : declare operator cast( ) as string : end type
operator S.let( byref s as const string ) : this.v = s : end operator
operator S.cast( ) as string : return this.v : end operator
type NT : v as string : declare operator let( n as long ) : declare operator let( s as string ) : declare operator cast( ) as string : end type
operator NT.let( n as long ) : this.v = "n" & n : end operator
operator NT.let( s as string ) : this.v = s : end operator
operator NT.cast( ) as string : return this.v : end operator
type V : x as long : declare operator let( n as long ) : declare operator cast( ) as long : end type
operator V.let( n as long ) : this.x = n : end operator
operator V.cast( ) as long : return this.x : end operator
dim shared as long cnt
dim shared as L g0
function f( n as long ) as long : cnt += 1 : return n : end function
function ft( ) byref as L : cnt += 1 : return g0 : end function
dim as L t, a( 3 ) : dim as S q, r, qa( 2 ) : dim as NT m : dim as L ptr p = @a( 2 ) : dim as long i = 4 : dim as string g = "q"
t.x = 20 : a( 1 ).x = 10 : a( 2 ).x = 30
t += 3 : print t.x;
t -= a( 1 ) : print t.x;
t *= 2 : print t.x;
t \= 3 : print t.x;
t mod= 5 : print t.x;
t shl= 3 : print t.x;
t or= 1 : print t.x;
t += t : print t.x;
t += 2.6 : print t.x
a( f( 1 ) ) += f( 5 ) : *p -= i : ft( ) += 7 : print a( 1 ).x; a( 2 ).x; g0.x; cnt
q.v = "s" : r.v = "r" : qa( 1 ).v = "w" : m.v = "1"
q += "a" & g : q &= i : q &= r : q &= q : print q.v
qa( f( 1 ) ) &= str( f( 6 ) ) : print qa( 1 ).v; cnt
m += "1" : print m.v
dim as V w : dim as long ptr np : w.x = 5 : w orelse= np : print w.x; : w andalso= np : print w.x
