'' A generic nothing instantiates is judged by nobody: fbc-modern 1.20 compiles this.
type N1
    as long a
    declare constructor( byval x as long )
end type
constructor N1( byval x as long )
    a = x
end constructor

sub take( byref r as N1 ) : end sub

sub f( of T )( byref r as N1 = type<N1>( ) )
    dim as N1 x = type<N1>( )
    dim as N1 ptr p = new N1( )
    dim as N1 ptr q = new N1
    dim as N1 ptr s = new N1[3]
    take( type( ) )
    x = type<N1>( )
end sub

sub d( of T )( byref r as T = type<T>( ) ) : end sub

function h( of T )( ) as N1
    return type<N1>( )
end function

type Box( of T )
    as T v
    type Inn
        as N1 ptr p = new N1( )
        as long z
    end type
    as Inn i
    declare sub m( )
end type
sub Box( of T ).m( )
    dim as N1 ptr p = new N1( )
end sub

print "ok"
