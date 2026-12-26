type S : x as long : declare operator cast( ) as long : declare operator let( s as string ) : end type
operator S.cast( ) as long : return this.x : end operator
operator S.let( s as string ) : this.x = val( s ) : end operator
type Txt : x as long : declare operator cast( ) as string : declare operator let( n as long ) : end type
operator Txt.cast( ) as string : return "1" : end operator
operator Txt.let( n as long ) : this.x = n : end operator
type L : x as long : declare operator cast( ) as long : declare operator let( n as long ) : end type
operator L.cast( ) as long : return this.x : end operator
operator L.let( n as long ) : this.x = n : end operator
dim t as S, u as Txt, v as L, n as long, p as long ptr, g as string
t orelse= 1
t andalso= 1
t += 1
t -= n
t *= 2
t /= 2
t \= 2
t mod= 2
t ^= 2
t shl= 1
t shr= 1
t and= n
t or= n
t xor= n
t eqv= n
t imp= n
t &= "a"
u += "a"
u &= "a"
u += 1
u orelse= 1
v += "a"
v -= p
v and= p
