'' A field list over a type with a bitfield beside an array, a nested UDT, a union or a
'' fixed-length string. Every line prints what fbc 1.10.1 prints, plain and -exx.
type U : x as long : y as long : fx( 0 to 3 ) as long : bf : 5 as long : end type
type N : a as long : b as short : end type
type M : x as long : n as N : b1 : 3 as long : b2 : 5 as long : z as double : end type
type B : b : 3 as long : y as long : end type
type A : b0 : 3 as long : m( 0 to 1 ) as B : e : 3 as long : n as B : z as long : end type
type D extends U : z as long : b2 : 4 as long : end type
type UN : union : i as long : type : a : 3 as long : b : 20 as long : end type : end union : y as long : c : 4 as long : end type
type S : b1 : 3 as long : f as zstring * 6 : y as long : end type

sub PU( byref v as U ) : print v.x; v.y; v.fx( 0 ); v.fx( 1 ); v.fx( 2 ); v.fx( 3 ); " "; v.bf : end sub
sub PM( byref v as M ) : print v.x; v.n.a; v.n.b; " "; v.b1; " "; v.b2; " "; v.z : end sub
sub PA( byref v as A )
    print v.b0; " "; v.m( 0 ).b; v.m( 0 ).y; " "; v.m( 1 ).b; v.m( 1 ).y; " "; v.e; " "; v.n.b; v.n.y; v.z
end sub
function G( ) as long : return 9 : end function
function MakeU( byval k as long ) as U : return type<U>( k, G( ), { k, 2 }, 7 ) : end function

dim shared us( 0 to 3 ) as U
us( 1 ).fx( 2 ) = 8 : us( 1 ).bf = 3
us( 1 ) = type( 5, 9 ) : PU( us( 1 ) )
us( 1 ) = type<U>( 5, G( ) ) : PU( us( 1 ) )
PU( us( 0 ) ) : PU( us( 2 ) )

dim k as long = 6, t as string = "ab"
dim v as U = ( k, 9, { 1, 2, 3, 4 }, 37 ) : PU( v )
v = type<U>( k, 9, { 1, k }, 7 ) : PU( v )
v = type<U>( k ) : PU( v )
PU( type<U>( k, 2 ) )
PU( MakeU( 3 ) )
dim pv as U ptr = new U : *pv = type<U>( 1, 2, { k, k } ) : PU( *pv ) : delete pv

dim nn as N = ( 21, 22 ), mm as M
mm = type<M>( k, type<N>( 2, k ), 3, 9, 1.5 ) : PM( mm )
mm = type<M>( k, nn, 3, 9, k ) : PM( mm )
mm = type<M>( k, ( k ), 3, 9, 2.5 ) : PM( mm )
dim m2 as M = ( k, ( 2, k ), 3, 9, 1.5 ) : PM( m2 )

dim b2 as B = ( 5, 6 ), aa as A
aa = type<A>( k, { b2, b2 }, 3, b2, 9 ) : PA( aa )
aa = type<A>( k, { ( 4, 2 ), ( 3, k ) }, 3, ( 1, 2 ), 9 ) : PA( aa )
aa = type<A>( k, { ( 4 ) }, 3, ( 1 ), 9 ) : PA( aa )

dim dd as D = ( v, k, 5 ) : print dd.x; dd.y; dd.z; " "; dd.b2
dim uu as UN : clear uu, 255, sizeof( uu )
uu = type<UN>( k, 2, 3 ) : print uu.i; " "; uu.a; " "; uu.b; uu.y; " "; uu.c

dim ss as S
ss = type<S>( k, "abc", 8 ) : print ss.b1; " ["; ss.f; "]"; ss.y
ss = type<S>( k, t & "xyzw", 8 ) : print ss.b1; " ["; ss.f; "]"; ss.y
ss = type<S>( k, t ) : print ss.b1; " ["; ss.f; "]"; ss.y

'' ...and into an element that a value's call moves (src/mir/lowerlate.tiko).
type Z : x as long : f as zstring * 6 : y as long : end type
dim shared du( any ) as U, ds( any ) as S, dz( any ) as Z
dim shared n as long
sub Grow( ) : n += 5000 : redim preserve du( 0 to n ) : redim preserve ds( 0 to n ) : redim preserve dz( 0 to n ) : end sub
function GrowN( ) as long : Grow( ) : return 9 : end function
function GrowS( ) as string : Grow( ) : return "str" : end function
redim du( 0 to 1 ) : redim ds( 0 to 1 ) : redim dz( 0 to 1 )
du( 1 ) = type<U>( 5, GrowN( ), { 1, GrowN( ) }, 3 ) : PU( du( 1 ) )
ds( 1 ) = type<S>( 5, GrowS( ), GrowN( ) ) : print ds( 1 ).b1; " ["; ds( 1 ).f; "]"; ds( 1 ).y
dz( 1 ) = type<Z>( 5, GrowS( ) ) : print dz( 1 ).x; " ["; dz( 1 ).f; "]"; dz( 1 ).y
