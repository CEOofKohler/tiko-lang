'' The same through an instance: once at its place, a note for each instance.
type T0 : x as long : end type
type TC : x as long : declare constructor( ) : end type
constructor TC( )
end constructor
sub f( of T )( byval q as T )
    dim p as T0 ptr = new T0( )
    dim a as T0 = type<T0>( )
    a = type( )
end sub
type Box( of T )
    v as T
    p as T0 ptr = new T0( )
    declare sub m( byval q as T0 ptr = new T0( ) )
end type
sub Box( of T ).m( byval q as T0 ptr )
    dim a as T0 = type<T0>( )
end sub
type Own( of T )
    p as T ptr = new T( )
end type
sub g( of T )( )
    dim a as T = type<T>( )
end sub
type Nest( of T )
    v as T
    type Q
        c as T0 ptr = new T0( )
    end type
    z as Q
end type
f( of long )( 1 )
f( of single )( 1 )
dim b as Box( of long )
dim o as Own( of T0 )
dim ok as Own( of TC )
g( of T0 )( )
g( of TC )( )
dim n as Nest( of long )
