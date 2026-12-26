type L : as long x : declare operator cast( ) as long : declare operator let( byval r as long ) : end type
operator L.cast( ) as long : return this.x : end operator
operator L.let( byval r as long ) : this.x = r : end operator
type Txt : as long x : declare operator cast( ) as string : declare operator let( byval r as long ) : end type
operator Txt.cast( ) as string : return "1" : end operator
operator Txt.let( byval r as long ) : this.x = r : end operator
type B : as long x : end type
type D extends B : as long y : end type
dim as L t : dim as Txt u : dim as long n : dim as string s : dim as ustring us : dim as zstring * 4 z : dim as B pb
dim as any ptr p : dim as long ptr q, q2 : dim as const long ptr cq : dim as ulong ptr uq : dim as B ptr bp : dim as D ptr dp
p -= q
q -= p
q -= uq
bp -= dp
s andalso= t
s orelse= t
us andalso= t
z orelse= t
s and= t
q andalso= t
q orelse= t
q or= t
n andalso= u
n orelse= u
u andalso= 1
u and= 1
t orelse= "a"
t andalso= u
pb andalso= 1
'' none of these
q -= q2
cq -= q
q -= 1
n andalso= t
t andalso= n
t orelse= t
