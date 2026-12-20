'' 'base( ... )' over a base with no constructor, with a '{ ... }' list for an array field. Every
'' line prints what fbc 1.10.1 prints, plain and -exx.
type N : a as long : b as long : end type
type V : x as long : n as N : fx( 0 to 1 ) as long : y as long : end type
type AN : m( 0 to 1 ) as N : z as long : end type
type G : g( 0 to 1, 0 to 1 ) as long : z as long : end type
type G3 : g( 0 to 1, 1 to 2, -1 to 1 ) as short : z as long : end type
type UB : union : f( 0 to 1 ) as long : i as long : end union : t as long : end type
type DV extends V : q as long : end type
type DN extends N : end type
type EN extends N : c as long : end type
type HE : e as EN : fx( 0 to 1 ) as long : end type
type FZ : s as zstring * 8 : fx( 0 to 1 ) as long : end type

dim shared nn as N = ( 21, 22 ), vv as V = ( 1, ( 2, 3 ), { 4, 5 }, 6 )
function F( byval v as long ) as long : print "<"; v; ">"; : return v : end function

#macro Derived( NAME, PARENT, ARGS... )
    type NAME extends PARENT
        w as long
        declare constructor( byval k as long )
    end type
    constructor NAME( byval k as long )
        base( ARGS )
        w = 3
    end constructor
#endmacro
#macro ShowV( NAME )
    scope
        dim o as NAME = NAME( 6 )
        print o.x; o.n.a; o.n.b; o.fx( 0 ); o.fx( 1 ); o.y; o.w
    end scope
#endmacro

Derived( V1, V, 1, ( 2, k ), { k, 4 }, 9 )
Derived( V2, V, 1, 2, k, { k, 4 }, 9 )             '' unbracketed: 2 and k flow on into n
Derived( V3, V, 1, nn, { k } )
Derived( V4, V, F( 1 ), ( F( 2 ) ), { F( 3 ), F( k ) }, F( 5 ) )
Derived( V5, DV, 1, ( 2, k ), { k, 4 }, 9, 7 )     '' the base of the base, flowed into
Derived( V6, DV, ( 1, ( 2, k ), { k, 4 }, 9 ), 7 ) '' ...as a list of its own
Derived( V7, DV, vv, 7 )                           '' ...and as one object
ShowV( V1 )
ShowV( V2 )
ShowV( V3 )
ShowV( V4 )
ShowV( V5 ) : dim o5 as V5 = V5( 6 ) : print o5.q
ShowV( V6 )
ShowV( V7 )

Derived( A1, AN, { ( 1, 2 ), ( 3, k ) }, 5 )
Derived( A2, AN, { nn, ( k ) }, 5 )
Derived( A3, AN, { 1, 2, 3, k }, 5 )
#macro ShowA( NAME )
    scope
        dim o as NAME = NAME( 6 )
        print o.m( 0 ).a; o.m( 0 ).b; o.m( 1 ).a; o.m( 1 ).b; o.z; o.w
    end scope
#endmacro
ShowA( A1 )
ShowA( A2 )
ShowA( A3 )

'' A row with fewer values than it holds pads its own.
Derived( R1, G, { { 1 }, { 2, k } }, 5 )
Derived( R2, G, { { 1 } }, 5 )
Derived( R3, G3, { { { 1 }, { 2, k } }, { { 3, 4, 5 } } }, 9 )
scope
    dim o1 as R1 = R1( 6 ) : print o1.g( 0, 0 ); o1.g( 0, 1 ); o1.g( 1, 0 ); o1.g( 1, 1 ); o1.z
    dim o2 as R2 = R2( 6 ) : print o2.g( 0, 0 ); o2.g( 0, 1 ); o2.g( 1, 0 ); o2.g( 1, 1 ); o2.z
    dim o3 as R3 = R3( 6 )
    for i as long = 0 to 1 : for j as long = 1 to 2 : for l as long = -1 to 1
        print o3.g( i, j, l );
    next l, j, i
    print o3.z; o3.w
end scope

'' A union takes one value, for its first member -- here an array.
Derived( U1, UB, { 1, k }, 5 )
scope
    dim o as U1 = U1( 6 ) : print o.f( 0 ); o.f( 1 ); o.t; o.w
end scope

Derived( M1, DN, 1, k )
Derived( M2, DN, nn )
Derived( E1, HE, ( 1, 2, 3 ), { k, 4 } )
Derived( E2, HE, nn, 3, { k, 4 } )
Derived( E3, HE, nn, 3 )
scope
    dim o1 as M1 = M1( 6 ) : print o1.a; o1.b; o1.w
    dim o2 as M2 = M2( 6 ) : print o2.a; o2.b; o2.w
    dim h1 as E1 = E1( 6 ) : print h1.e.a; h1.e.b; h1.e.c; h1.fx( 0 ); h1.fx( 1 )
    dim h2 as E2 = E2( 6 ) : print h2.e.a; h2.e.b; h2.e.c; h2.fx( 0 ); h2.fx( 1 )
    dim h3 as E3 = E3( 6 ) : print h3.e.a; h3.e.b; h3.e.c; h3.fx( 0 ); h3.fx( 1 )
end scope

Derived( Z1, FZ, "abc", { k, 4 } )
scope
    dim o as Z1 = Z1( 6 ) : print "["; o.s; "]"; o.fx( 0 ); o.fx( 1 )
end scope

'' The same lists given to 'type<T>( ... )' and 'new', whose short rows and unions were wrong too.
dim k as long = 6
dim g1 as G = type<G>( { { 1 }, { 2, k } }, 5 )
print g1.g( 0, 0 ); g1.g( 0, 1 ); g1.g( 1, 0 ); g1.g( 1, 1 ); g1.z
dim pg as G ptr = new G( { { 1 } }, 5 )
print pg->g( 0, 0 ); pg->g( 0, 1 ); pg->g( 1, 0 ); pg->g( 1, 1 ); pg->z
dim b1 as UB = type<UB>( { 1, k }, 5 )
print b1.f( 0 ); b1.f( 1 ); b1.t
dim h4 as HE = type<HE>( nn, 3, { k } )
print h4.e.a; h4.e.b; h4.e.c; h4.fx( 0 ); h4.fx( 1 )
