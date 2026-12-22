type P1 : x as long : end type
type D1 extends P1 : z as long : end type
type A1T as P1
type O1 : v as long : declare operator cast( ) as P1 : declare operator cast( ) as long : end type
operator O1.cast( ) as P1 : dim as P1 r : r.x = v + 100 : return r : end operator
operator O1.cast( ) as long : return v : end operator
type O4 : g as P1 : declare operator cast( ) byref as P1 : end type
operator O4.cast( ) byref as P1 : return g : end operator
type K1 : x as long : declare constructor( ) : declare constructor( as long ) : end type
constructor K1( ) : end constructor
constructor K1( a as long ) : x = a * 2 : end constructor
type T2 : m as P1 : declare sub go( ) : end type
sub T2.go( ) : print cast( T2, this ).m.x : end sub
type D2 extends P1 : declare sub go( ) : end type
sub D2.go( ) : print cast( P1, this ).x : end sub
function mk( ) as P1 : dim as P1 r : r.x = 77 : return r : end function
dim as P1 p : p.x = 7
dim as P1 ptr pp = @p
dim as D1 d : d.x = 8
dim as O1 o : o.v = 1
dim as O4 o4v : o4v.g.x = 9
dim as K1 k = K1( 5 )
dim as T2 t : t.m.x = 5
dim as D2 dd : dd.x = 6
print cast( P1, p ).x; cast( A1T, p ).x; cast( const P1, p ).x; cast( P1, *pp ).x
print cast( P1, d ).x; cast( P1, o ).x; cast( P1, o4v ).x; cast( K1, k ).x
print cast( P1, mk( ) ).x; cast( P1, type<P1>( 4 ) ).x
t.go( ) : dd.go( )
cast( P1, d ).x = 3 : print d.x
