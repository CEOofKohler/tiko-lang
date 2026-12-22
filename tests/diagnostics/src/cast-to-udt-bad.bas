type P1 : x as long : end type
type D1 extends P1 : z as long : end type
type P2 : x as long : end type
type K1 : x as long : declare constructor( ) : declare constructor( as long ) : declare constructor( byref r as P1 ) : end type
constructor K1( ) : end constructor
constructor K1( a as long ) : x = a * 2 : end constructor
constructor K1( byref r as P1 ) : x = r.x : end constructor
type O1 : v as long : declare operator cast( ) as P1 : end type
operator O1.cast( ) as P1 : dim as P1 r : r.x = v + 100 : return r : end operator
type O2 extends O1 : w as long : end type
type O3 : v as long : declare operator cast( ) as D1 : end type
operator O3.cast( ) as D1 : dim as D1 r : return r : end operator
enum EE : A1 = 3 : end enum
union U1 : a as long : b as single : end union
dim as long l = 42 : dim as P1 p : dim as P2 q : dim as string s : dim as O2 o2v : dim as O3 o3v
print cast( P1, l ).x
print cast( D1, p ).x
print cast( P1, q ).x
print cast( K1, l ).x
print cast( K1, p ).x
print cast( P1, @p ).x
print cast( P1, s ).x
print cast( P1, 1.5 ).x
print cast( U1, l ).a
print cast( P1, A1 ).x
print cast( P1, o2v ).x
print cast( P1, o3v ).x
dim as P1 r = cast( P1, l )
p = cast( P1, l )
