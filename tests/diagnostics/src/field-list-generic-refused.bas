'' A brace list on a field that is no array, inside a generic type's method: refused in each
'' instance, as the same code without generics is (fbc-modern 1.20's 63, per instantiation).
type N : a as long : b as long : end type
type P : x as long : y as long : end type
type Box( of T )
    v as T
    fx( 0 to 1 ) as long
    declare sub m( )
end type
sub Box( of T ).m( )
    dim z as T = ( { 1 }, 2 )
    dim w as T = type<T>( { 1 }, 2 )
    dim q as T ptr = new T( { 1 }, 2 )
    dim b as Box( of T ) = ( { 1 }, { 2, 3 } )
    delete q
end sub
type Box2( of T )
    a as T
    fx( 0 to 1 ) as long
    declare sub m( )
end type
sub Box2( of T ).m( )
    dim z as Box2( of T ) = ( { 1 }, { 2, 3 } )
end sub
dim b as Box( of P )
b.m( )
dim b2 as Box2( of long )
b2.m( )
