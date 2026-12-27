' 'T( s )', 'new T( s )' and 'type<T>( s )' of a T copy it where T has a copy constructor, written or implied by a
' member or a base: s's own cast does not hand it to 'constructor( u as string )'.
type Text0
    t as string
end type
type OO
    v as long
    declare constructor( )
    declare constructor( byref q as const OO )
end type
constructor OO( )
    v = 3
end constructor
constructor OO( byref q as const OO )
    v = q.v
end constructor

#macro cases( TT, isA, fields, param, castAs, answer )
type TT isA
    x as long
    fields
    declare constructor( )
    declare constructor( param )
    declare operator cast( ) as castAs
    declare const function dup( ) as TT
end type
constructor TT( )
end constructor
constructor TT( param )
    x = 100
end constructor
operator TT.cast( ) as castAs
    return answer
end operator
const function TT.dup( ) as TT
    return TT( this )
end function
type D##TT extends TT
    y as long
    declare constructor( )
    declare operator cast( ) as castAs
end type
constructor D##TT( )
end constructor
operator D##TT.cast( ) as castAs
    return answer
end operator
function sliced##TT( byref d as D##TT ) as TT
    return d
end function
function made##TT( ) as TT
    dim as TT r
    r.x = 7
    return r
end function
scope
    dim as TT s
    s.x = 5
    dim as const TT c = s
    dim as TT ptr n = new TT( s ), m = new TT( c )
    dim as TT a = TT( s ), l( 1 ) = { TT( s ), TT( c ) }
    var v = TT( s )
    dim as TT w
    w = TT( s )
    print n->x; m->x; a.x; l( 0 ).x; l( 1 ).x; v.x; w.x; TT( s ).x; TT( c ).x; ( type<TT>( s ) ).x; s.dup( ).x; TT( made##TT( ) ).x;
    delete n
    delete m
    dim as D##TT d
    d.x = 6
    dim as TT i = d
    n = new TT( d )
    print i.x; n->x; TT( d ).x; sliced##TT( d ).x; TT( answer ).x
    delete n
end scope
#endmacro
#define isRoot
cases( S1, isRoot, g as string, u as string, string, "abcd" )
cases( S2, isRoot, g as string, byval u as const zstring ptr, zstring ptr, @"abcd" )
cases( S3, isRoot, o as OO, n as long, long, 9 )
cases( S4, extends Text0, g as long, byref u as const string, string, "abcd" )
cases( S5, isRoot, g( any ) as long, u as string, string, "abcd" )

' plain fields: no copy constructor, so the cast is used
type Plain
    x as long
    declare constructor( )
    declare constructor( u as string )
    declare operator cast( ) as string
end type
constructor Plain( )
end constructor
constructor Plain( u as string )
    x = 100
end constructor
operator Plain.cast( ) as string
    return "abcd"
end operator
type DPlain extends Plain
    y as long
    declare constructor( )
    declare operator cast( ) as string
end type
constructor DPlain( )
end constructor
operator DPlain.cast( ) as string
    return "abcd"
end operator
function slicedPlain( byref d as DPlain ) as Plain
    return d
end function
dim as Plain p
p.x = 5
dim as DPlain dp
dp.x = 6
dim as Plain p2 = p, p3 = dp
print Plain( p ).x; ( new Plain( p ) )->x; p2.x; p3.x; slicedPlain( dp ).x

' the string and the owner are copied too
dim as S1 k
k.x = 5
k.g = "keep"
dim as S1 ptr kn = new S1( k )
k.g = "changed"
print kn->g; " "; k.g
delete kn
