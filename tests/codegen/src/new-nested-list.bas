'' A field list given to 'new' -- nested lists, bitfields, unions, fixed-length strings -- and to
'' 'base( )'. Every line prints what fbc 1.10.1 prints, plain and -exx.
type N : a as long : b as long : end type
type V : x as long : n as N : fx( 0 to 1 ) as long : y as long : end type
type U : b1 : 3 as long : b2 : 7 as long : y as long : end type
type B : x as long : y as long : end type
type D extends B : z as long : n as N : end type
type D2 extends D : w as long : end type
type W : s as zstring * 6 : y as double : c as byte : end type
type UN : union : i as long : d as double : end union : t as long : end type
type AN : m( 0 to 1 ) as N : z as long : end type
type C : v as long : declare constructor( byval a as long, byval b as long ) : end type
constructor C( byval a as long, byval b as long ) : v = a * 10 + b : end constructor
type BV extends V : w as long : declare constructor( byval k as long ) : end type
constructor BV( byval k as long ) : base( 1, ( k ) ) : w = 3 : end constructor
type BU extends U : w as long : declare constructor( byval k as long ) : end type
constructor BU( byval k as long ) : base( 1, k, 5 ) : w = 3 : end constructor

sub PV( byval p as V ptr ) : print p->x; p->n.a; p->n.b; p->fx( 0 ); p->fx( 1 ); p->y : end sub
sub PU( byval p as U ptr ) : print p->b1; " "; p->b2; p->y : end sub
sub PB( byval p as U ptr ) : print p->b1; " "; p->b2 : end sub      '' fbc leaves y as malloc gave it
sub PD( byval p as D ptr ) : print p->x; p->y; p->z; p->n.a; p->n.b : end sub
sub PA( byval p as AN ptr ) : print p->m( 0 ).a; p->m( 0 ).b; p->m( 1 ).a; p->m( 1 ).b; p->z : end sub
sub PW( byval p as W ptr ) : print "["; p->s; "]"; p->y; p->c : end sub
function F( byval s as string, byval v as long ) as long : print s; " "; : return v : end function

dim shared buf( 0 to 63 ) as ubyte
function Raw( ) as any ptr      '' placement storage, full of ones
    for i as long = 0 to 63 : buf( i ) = 255 : next
    return @buf( 0 )
end function

dim k as long = 6, nn as N = ( 21, 22 ), bb as B = ( 31, 32 ), t as string = "abcdefgh"
PV( new V( 1, ( 2, k ), { k, 4 }, 9 ) )
PV( new V( 1, ( 2 ) ) )
PV( new V( 1, nn, { k } ) )
PV( new V( 1, type<N>( 2, k ), { k, 4 }, 9 ) )
PV( new V( k ) )
PV( new V( type<V>( 1, ( 2, k ), { k, 4 }, 9 ) ) )
PV( new( Raw( ) ) V( 1, ( 2, k ), { k, 4 }, 9 ) )
PV( new( Raw( ) ) V( 1, ( 2 ) ) ) : print buf( sizeof( V ) )

PB( new U( 1, k ) )
PB( new U( k ) )
PU( new( Raw( ) ) U( 1, k, 5 ) )

PD( new D( 1, 2, 3, ( 4, 5 ) ) )
PD( new D( bb, 3, nn ) )
PD( new D( ( 1 ), 3, ( 4 ) ) )
dim e as D2 ptr = new D2( 1, 2, 3, ( 4, k ), 8 ) : PD( e ) : print e->w

PA( new AN( { ( 1, 2 ), ( 3, k ) }, 5 ) )
PA( new AN( { ( 1 ), nn } ) )
PW( new W( "abc", 2.5, 7 ) )
PW( new W( t, k ) )
dim q as UN ptr = new UN( 5, k ) : print q->i; q->t

'' The arguments are read inside the null check, in order.
PV( new V( F( "a", 1 ), ( F( "b", 2 ), F( "c", 3 ) ), { F( "d", 4 ) }, F( "e", 5 ) ) )
dim shared reads as long
function G( byval v as long ) as long : reads += 1 : return v : end function
dim np as any ptr = 0
dim z as V ptr = new( np ) V( G( 1 ), ( G( 2 ) ) ) : print z = 0; reads
dim zu as U ptr = new( np ) U( G( 1 ), G( 2 ) ) : print zu = 0; reads

'' ...and what 'new' did already: a constructor, one value a field, a list over its own storage.
dim c1 as C ptr = new C( 4, 2 ) : print c1->v
dim p as B ptr = new B( 7, 8 ) : print p->x; p->y
p = new( p ) B( p->y, p->x ) : print p->x; p->y

PV( new BV( k ) )
PU( new BU( k ) )
