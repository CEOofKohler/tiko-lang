'' 'new T0( )', 'type<T0>( )' and 'type( )' over a type with nothing to construct, in the text of
'' generics nothing instantiates: fbc-modern 1.20 compiles this.
type T0 : x as long : end type
type TC : x as long : declare constructor( ) : end type
constructor TC( )
end constructor
sub f( of T )( byval q as T )
    dim p as T0 ptr = new T0( )
    dim a as T0 = type<T0>( )
    dim b as T0 = type( )
    b = type( )
    var g = function( ) as T0 ptr
        return new T0( )
    end function
end sub
function h( of T )( byval q as T, byref r as T0 = type<T0>( ) ) as T0
    return type( )
end function
type Box( of T )
    v as T
    p as T0 ptr = new T0( )
    declare sub m( byval q as T0 ptr = new T0( ) )
end type
sub Box( of T ).m( byval q as T0 ptr )
    dim a as T0 = type<T0>( )
end sub
type Nest( of T )
    v as T
    type Q
        c as T0 ptr = new T0( )
    end type
    z as Q
end type
'' ...and one that is instantiated, with a T that has a constructor.
sub g( of T )( )
    dim a as T = type<T>( )
    dim p as T ptr = new T( )
    delete p
end sub
type Good( of T )
    v as T = any
    p as T ptr = new T( )
end type
g( of TC )( )
dim x as Good( of TC )
