'' The field lists braceinit.tiko BrJudge_ must not refuse. The first part is legal in fbc and prints
'' what fbc 1.10.1 prints; the part under '#if' is tiko's alone.
type N : a as long : b as long : end type
type V : x as long : n as N : fx( 0 to 1 ) as long : y as long : end type
type VV : v as V : t as long : end type
type DV extends V : q as long : end type
type AN : m( 0 to 1 ) as N : z as long : end type
type G : g( 0 to 1, 0 to 1 ) as long : z as long : end type
type UB : union : f( 0 to 1 ) as long : i as long : end union : t as long : end type
type W2 : fx( 0 to 1 ) as long : gx( 0 to 1 ) as long : end type
type Cn : c as long : declare operator cast( ) as N : end type
operator Cn.cast( ) as N : dim r as N = ( c, c + 1 ) : return r : end operator
dim shared k as long = 6, nn as N = ( 21, 22 ), vv1 as V = ( 1, ( 2, 3 ), { 4, 5 }, 6 ), cn1 as Cn = ( 81 )
function FN( ) as N : return nn : end function
sub Show( byref t as const string, byval p as long ptr, byval n as long )
    print t;
    for i as long = 0 to n - 1 : print p[i]; : next
    print
end sub
#macro All( T, ARGS... )
    scope
        dim a as T = type<T>( ARGS )
        dim b as T = ( ARGS )
        dim c as T ptr = new T( ARGS )
        Show( "t", cast( long ptr, cast( any ptr, @a ) ), sizeof( T ) \ 4 )
        Show( "d", cast( long ptr, cast( any ptr, @b ) ), sizeof( T ) \ 4 )
        Show( "n", cast( long ptr, cast( any ptr, c ) ), sizeof( T ) \ 4 )
        delete c
    end scope
#endmacro
All( V, 1, ( 2, k ), { k, 4 }, 9 )
All( V, 1, 2, k, { k, 4 }, 9 )
All( V, 1, FN( ), { k }, 9 )
All( V, ( 1 ), ( ( 2 ), ( k ) ), { ( k ), ( 4 ) }, ( 9 ) )
All( V, vv1 )
All( V, 1 )
All( VV, ( 1, ( 2, 3 ), { 4, 5 }, 6 ), 7 )
All( VV, vv1, 7 )
All( DV, 1, ( 2, 3 ), { 4, 5 }, 6, 7 )
All( AN, { ( 1, 2 ), nn }, 5 )
All( AN, { 1, 2, 3, 4 }, 5 )
All( G, { { 1, 2 }, { 3 } }, 5 )
All( UB, { 1, k }, 5 )
scope                       '' an object that reaches n by its 'operator cast'
    dim z as V = ( 1, cn1, { k, 4 }, 9 )
    print z.x; z.n.a; z.fx( 0 ); z.fx( 1 ); z.y
end scope
#if defined( TIKO_OS_WINDOWS ) or defined( TIKO_OS_LINUX )
All( V, 1, ( 2, k ), 6, 4, 9 )                      '' an array field without its braces
All( V, 1, ( 2, k ), ( 6, 4 ), 9 )
All( W2, ( 1, 2 ), { 3, 4 } )
All( V, ( 1, ( 2, k ), { k, 4 }, 9 ) )              '' the whole list in parentheses of its own
All( G, { 1, 2, 3, 4 }, 5 )                         '' two dimensions in one list
type GV( of T ) : x as T : fx( 0 to 1 ) as T : declare function Make( byval v as T ) as GV( of T ) : end type
function GV( of T ).Make( byval v as T ) as GV( of T )
    return type<GV( of T )>( v, { v, v } )
end function
dim g as GV( of N ) = ( ( 1, 2 ), { ( 3, 4 ), nn } )
dim h as GV( of N ) = g.Make( nn )
print g.x.b; g.fx( 0 ).a; g.fx( 1 ).b; h.x.a; h.fx( 1 ).b
#endif
