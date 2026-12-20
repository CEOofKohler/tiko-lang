'' An object in a field list that is not the field itself is converted by its 'operator cast'.
'' fbc tries the innermost first field, then each type around it: an object that casts to long
'' fills 'a' of an N and the next value 'b', one that casts to N is the whole N, and one that
'' casts to both is the long. The object's own bytes were stored over the field instead.
'' Expected output: fbc 1.10.1.

type N : a as long : b as long : end type
type V : x as long : n as N : fx( 0 to 1 ) as long : y as long : end type
type W : x as long : v as V : t as long : end type
type AN : m( 0 to 1 ) as N : z as long : end type
type DN extends N : end type
type EN extends N : c as long : end type
type MX : x as long : u as ubyte : b as boolean : l as longint : s as single : end type

type Cs : c as long : declare operator cast( ) as long : end type
operator Cs.cast( ) as long : return c : end operator
type Cn : c as long : declare operator cast( ) as N : end type
operator Cn.cast( ) as N : return type<N>( c, c + 1 ) : end operator
type Cb : c as long : declare operator cast( ) as N : declare operator cast( ) as long : end type
operator Cb.cast( ) as N : return type<N>( c, c + 1 ) : end operator
operator Cb.cast( ) as long : return 500 + c : end operator
type Cr : c as long : o as N : declare operator cast( ) byref as N : end type
operator Cr.cast( ) byref as N : return o : end operator
type Cd : c as long : pad( 0 to 3 ) as long : declare operator cast( ) as double : end type
operator Cd.cast( ) as double : return c + 0.75 : end operator
type Cv : c as long : declare operator cast( ) as V : end type
operator Cv.cast( ) as V : return type<V>( c, ( c + 1, c + 2 ), { c + 3, c + 4 }, c + 5 ) : end operator
type Cu : c as long : declare operator cast( ) as ubyte : end type
operator Cu.cast( ) as ubyte : return c + 250 : end operator
type Ct : c as long : declare operator cast( ) as boolean : end type
operator Ct.cast( ) as boolean : return c <> 0 : end operator

'' 'this' is an object too.
type Q
    c as long
    d as long
    declare operator cast( ) as N
    declare function asField( ) as V
    declare function asList( ) as V
end type
type VQ : x as long : q as Q : y as long : end type
operator Q.cast( ) as N : return type<N>( c, c + 5 ) : end operator
function Q.asField( ) as V : return type<V>( 1, this, { 2, 3 }, 4 ) : end function
function Q.asList( ) as V
    dim as VQ w = ( 6, this, 7 )
    dim as V r = ( w.x, ( w.q.c, w.q.d ), { w.y, 0 }, 8 )
    return r
end function
type R : c as long : declare operator cast( ) as long : declare function all_( ) as V : end type
operator R.cast( ) as long : return c + 100 : end operator
function R.all_( ) as V : return type<V>( this, this, this, { this, 5 }, this ) : end function

dim shared as long calls
dim shared as Cn cn1 = ( 81 )
function made( ) as Cn : calls += 1 : return cn1 : end function

type B1 extends V : w as long : declare constructor( ) : declare constructor( byref o as Cs ) : end type
constructor B1( ) : base( 1, cn1, { 6, 4 }, 9 ) : w = 3 : end constructor
constructor B1( byref o as Cs ) : base( 1, o, 5 ) : w = 4 : end constructor

type F1 : z as long : one as N = ( cn1 ) : lst as V = ( 1, cn1, { 2, 3 }, 4 ) : arr( 0 to 1 ) as N = { cn1, ( 5, 6 ) } : end type

sub pn( byref s as string, byref z as N )
    print s; z.a; z.b
end sub
sub pv( byref s as string, byref z as V )
    print s; z.x; z.n.a; z.n.b; z.fx( 0 ); z.fx( 1 ); z.y
end sub

sub lists( )
    dim as Cs cs1 = ( 71 )
    dim as Cb cb1 = ( 61 )
    dim as Cr cr1 = ( 1, ( 33, 34 ) )
    dim as Cd cd1 = ( 7 )
    dim as Cv cv1 = ( 100 )
    dim as N nn = ( 21, 22 )
    dim as long k = 6

    pv( "literal N    ", type<V>( 1, cn1 ) )
    pv( "literal long ", type<V>( 1, cs1, 5 ) )
    pv( "literal both ", type<V>( 1, cb1, 5 ) )
    dim as V d1 = ( 1, cn1, { k, 4 }, 9 )
    pv( "dim N        ", d1 )
    dim as V d2 = ( 1, cs1, 5 )
    pv( "dim long     ", d2 )
    dim as V d3 = ( 1, cr1, { k, 4 }, 9 )
    pv( "byref        ", d3 )
    dim as V d4 = ( cd1, cd1, cd1, { cd1, cd1 }, cd1 )
    pv( "double       ", d4 )
    dim as V d5 = ( 1, ( cn1 ), { k, 4 }, 9 )
    pv( "bracketed N  ", d5 )
    dim as V d6 = ( 1, ( cb1 ), { k, 4 }, 9 )
    pv( "bracketed    ", d6 )
    dim as V d7 = ( 1, type<Cn>( 5 ), { k, 4 }, 9 )
    pv( "its literal  ", d7 )
    dim as V d8 = ( 1, made( ), { k, 4 }, 9 )
    pv( "its call     ", d8 )
    print "calls        "; calls
    dim as V d9 = ( 1, nn, { k, 4 }, 9 )
    pv( "an N         ", d9 )
    dim as V ptr p = new V( 1, cn1, { k, 4 }, 9 )
    pv( "new N        ", *p ) : delete p
    p = new V( 1, cs1, 5 )
    pv( "new long     ", *p ) : delete p
    dim as W w1 = ( 1, cv1, 8 )
    pv( "a V          ", w1.v ) : print w1.x; w1.t
    dim as W w2 = ( 1, cs1, cn1, { 3, 4 }, 5, 7 )
    pv( "two deep     ", w2.v ) : print w2.x; w2.t
    dim as MX m = type<MX>( cs1, type<Cu>( 3 ), type<Ct>( 9 ), cs1, cd1 )
    print "mixed        "; m.x; m.u; m.b; m.l; m.s
end sub

sub arrays( )
    dim as Cs cs1 = ( 71 )
    dim as Cb cb1 = ( 61 )
    dim as Cr cr1 = ( 1, ( 33, 34 ) )
    dim as DN dn1 = ( 23, 24 )
    dim as EN en1 = ( 41, 42, 43 )
    dim as N a( 0 to 5 ) = { cn1, cr1, cb1, dn1, en1, type<Cn>( 5 ) }
    for i as long = 0 to 5 : pn( "element      ", a( i ) ) : next
    dim as N b( 0 to 1, 0 to 1 ) = { { cn1, cr1 }, { en1 } }
    pn( "row 0        ", b( 0, 1 ) ) : pn( "row 1        ", b( 1, 0 ) )
    dim as AN c = ( { cs1, 2, cs1, 3 }, 7 )
    print "field array  "; c.m( 0 ).a; c.m( 0 ).b; c.m( 1 ).a; c.m( 1 ).b; c.z
    dim as AN d = ( { en1, dn1 }, 7 )
    print "derived      "; d.m( 0 ).a; d.m( 0 ).b; d.m( 1 ).a; d.m( 1 ).b; d.z
end sub

lists( )
arrays( )
dim as B1 e1
pv( "base N       ", e1 ) : print e1.w
dim as Cs cs2 = ( 71 )
dim as B1 e2 = B1( cs2 )
pv( "base long    ", e2 ) : print e2.w
dim as F1 f
pn( "field        ", f.one ) : pv( "field list   ", f.lst ) : pn( "field array  ", f.arr( 0 ) ) : pn( "field array  ", f.arr( 1 ) )
dim as Q q1 = ( 44, 45 )
pv( "this         ", q1.asField( ) ) : pv( "this, whole  ", q1.asList( ) )
dim as R r1 = ( 44 )
pv( "this, long   ", r1.all_( ) )
