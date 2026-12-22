'' ...and through an instance each is reported once, with a note per instance.
type N1
    as long a
    declare constructor( byval x as long )
end type
constructor N1( byval x as long )
    a = x
end constructor
type N2
    as long a
    declare constructor( byval x as long )
    declare constructor( byval x as long, byval y as long )
end type
constructor N2( byval x as long ) : end constructor
constructor N2( byval x as long, byval y as long ) : end constructor

sub f( of T )( )
    dim as N1 x = type<N1>( )
    dim as N1 ptr p = new N1( )
    dim as N2 y = type<N2>( )
end sub
f( of long )( )
f( of single )( )

type Fld( of T )
    as T ptr p = new T( )
    as long k
end type
dim as Fld( of N1 ) b

sub d( of T )( byref r as T = type<T>( ) )
end sub
d( of N1 )( )
