'' Field lists fbc 1.10.1 takes, which tiko refused or built wrong: a '{ ... }' for an array of a UDT
'' whose first field is an array, elements unbracketed, in 'type<T>( )', 'new', 'base( )' and 'dim'; a
'' parameter default '( ... )' over a UDT; and the legal lists of a generic type's methods.
type N : a as long : b as long : end type
type V : x as long : n as N : fx( 0 to 1 ) as long : y as long : end type
type P : x as long : y as long : end type
type UB : union : f( 0 to 1 ) as long : i as long : end union : t as long : end type
type AUB : a( 0 to 1 ) as UB : z as long : end type
type AN : m( 0 to 1 ) as N : z as long : end type
type D extends AUB : w as long : declare constructor( byval k as long ) : end type
constructor D( byval k as long ) : base( { { 1, k }, 5, { 2 } }, 7 ) : w = 3 : end constructor
dim shared k as long = 6
sub dumpl( byval tag as long, byval q as any ptr, byval n as long )
    dim p as long ptr = q
    print tag;
    for i as long = 0 to n \ 4 - 1 : print p[i]; : next : print
end sub
sub Lists( )
    dim t as AUB = type<AUB>( { { 1, k }, 5, { 2 } }, 7 )
    dumpl( 20, @t, sizeof( t ) )
    dim pn as AUB ptr = new AUB( { { 1, k }, 5, { 2 } }, 7 )
    dumpl( 14, pn, sizeof( *pn ) )
    delete pn
    dim b as D = D( 6 )
    dumpl( 2, @b, sizeof( b ) )
    dim dd as AUB = ( { { 1, k }, 5, { 2 } }, 7 )
    dumpl( 4, @dd, sizeof( dd ) )
    dim x as V
    x = type( 1, ( 2, k ), { k, 4 }, 9 )
    dumpl( 24, @x, sizeof( x ) )
end sub
sub Def1( byval z as V = ( 1, ( 2, 3 ), { 4, 5 }, 6 ) ) : dumpl( 16, @z, sizeof( z ) ) : end sub
sub Def2( byref z as V = ( 1, ( 2, 3 ), { 4, 5 } ) ) : dumpl( 18, @z, sizeof( z ) ) : end sub
type Box( of T )
    v as T
    declare sub m( )
end type
sub Box( of T ).m( )
    dim z as T = ( { 1, 2 }, 3 )
    dim w as T = type<T>( { 4 }, 5 )
    dim q as T ptr = new T( { 6, 7 }, 8 )
    dumpl( 7, @z, sizeof( z ) ) : dumpl( 8, @w, sizeof( w ) ) : dumpl( 9, q, sizeof( *q ) )
    delete q
end sub
Lists( )
Def1( )
Def1( type<V>( 9 ) )
Def2( )
dim bx as Box( of AN )
bx.m( )
