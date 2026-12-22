'' 'return w' and 'function = w', w a W2, W2 extends W1, out of an 'as W1'. Two results: R1 owns
'' something and travels through the hidden pointer; V1 comes back in its own slot and has a vtable.
dim shared as long cc, dc

type BB
    v as long
    declare constructor( )
    declare constructor( byref o as const BB )
    declare destructor( )
    declare operator let( byref o as const BB )
end type
constructor BB( )
    cc += 1
end constructor
constructor BB( byref o as const BB )
    cc += 1 : v = o.v
end constructor
destructor BB( )
    dc += 1 : v = 0
end destructor
operator BB.let( byref o as const BB )
    v = o.v
end operator

type R1
    s as string
    b as BB
end type
type R2 extends R1
    k as long
    c as BB
    t as string
    declare constructor( )
    declare constructor( byval n as long )
    declare function me1( ) as R1
    declare function me2( ) as R1
end type
type R3 extends R2
    j as long
end type
constructor R2( )
end constructor
constructor R2( byval n as long )
    b.v = n : s = "n" & n
end constructor
function R2.me1( ) as R1
    return this
end function
function R2.me2( ) as R1
    function = this
end function

type V1 extends object
    a as long
    declare virtual function who( ) as long
end type
function V1.who( ) as long
    return 1
end function
type V2 extends V1
    z( 0 to 9 ) as long
    c as BB
    declare constructor( byval n as long )
    declare function who( ) as long override
    declare function me( ) as V1
end type
constructor V2( byval n as long )
    a = n
end constructor
function V2.who( ) as long
    return 2
end function
function V2.me( ) as V1
    return this
end function

'' A type that takes another one through its constructor and its 'let'.
type P
    a as long
    b as long
end type
type Q
    a as long
    b as long
    declare constructor( )
    declare constructor( byref v as const P )
    declare operator let( byref v as const P )
end type
constructor Q( )
end constructor
constructor Q( byref v as const P )
    a = v.a * 10 : b = v.b * 10
end constructor
operator Q.let( byref v as const P )
    a = v.a * 100 : b = v.b * 100
end operator

dim shared gsh as R2
dim shared ga( 0 to 2 ) as R3

function byr1( byref w as R2 ) as R1
    return w
end function
function byr2( byref w as R2 ) as R1
    function = w
end function
function byr3( byref w as R3 ) as R1
    byr3 = w
end function
function byv( byval w as R2 ) as R1
    return w
end function
function locl( byval n as long ) as R1
    dim w as R2 = R2( n )
    return w
end function
function shrd( ) as R1
    return gsh
end function
function elem( byval i as long ) as R1
    return ga( i )
end function
function ptr_( byval p as R3 ptr ) as R1
    return *p
end function
function lit1( byval n as long ) as R1
    return type<R2>( n )
end function
function lit2( byval n as long ) as R1
    function = type<R2>( n )
end function
function vr( byref w as V2 ) as V1
    return w
end function
function vf( byref w as V2 ) as V1
    function = w
end function
function vl1( byval n as long ) as V1
    return type<V2>( n )
end function
function vl2( byval n as long ) as V1
    function = type<V2>( n )
end function
function q1( ) as Q
    return type<P>( 3, 4 )
end function
function q2( ) as Q
    function = type<P>( 3, 4 )
end function

sub show( byref n as string, byref r as const R1 )
    print n; " "; r.s; r.b.v;
end sub
sub counts( )
    print " c"; cc; " d"; dc
    cc = 0 : dc = 0
end sub

sub main_( )
    dim as R2 w = R2( 5 )
    dim as R3 h
    h.b.v = 6 : h.s = "h" : gsh.b.v = 7 : gsh.s = "gs" : ga( 1 ).b.v = 8 : ga( 1 ).s = "ga"
    dim as V2 v = V2( 9 )
    cc = 0 : dc = 0
    show( "byref", byr1( w ) ) : counts( )
    show( "function", byr2( w ) ) : counts( )
    show( "name", byr3( h ) ) : counts( )
    show( "byval", byv( w ) ) : counts( )
    show( "local", locl( 4 ) ) : counts( )
    show( "shared", shrd( ) ) : counts( )
    show( "element", elem( 1 ) ) : counts( )
    show( "pointer", ptr_( @h ) ) : counts( )
    show( "this", w.me1( ) ) : counts( )
    show( "this=", h.me2( ) ) : counts( )
    show( "literal", lit1( 2 ) ) : counts( )
    show( "literal=", lit2( 3 ) ) : counts( )
    byr1( w )
    print "dropped"; : counts( )
    scope
        dim as R1 x = byr1( w )
        show( "dim", x )
    end scope
    counts( )
    print w.s; w.b.v; " "; h.s; h.b.v; " "; gsh.s; gsh.b.v; " "; ga( 1 ).s; ga( 1 ).b.v
    dim as V1 a = vr( v ), b = vf( v ), c = v.me( ), d = vl1( 10 ), e = vl2( 11 )
    dim as V1 ptr pa = @a, pb = @b, pc = @c, pd = @d, pe = @e
    print pa->a; pa->who( ); pb->a; pb->who( ); pc->a; pc->who( ); pd->a; pd->who( ); pe->a; pe->who( )
    print v.a; v.who( ); : counts( )
    dim as Q z = q1( )
    print z.a; z.b;
    z = q2( )
    print z.a; z.b
end sub
main_( )
