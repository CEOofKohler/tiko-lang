'' A PRIVATE DEFAULT CONSTRUCTOR BESIDE A PUBLIC ONE THAT TAKES THE VALUE. 'dim as T a = 5' runs the
'' second, and 'type<T>( 5 )' names it, so the first is not the question: only 'T( 5 )' was let in.
type T
    n as integer
    declare constructor( byval v as integer )
    declare constructor( byref s as const string )
    private:
    declare constructor( )
end type
constructor T( )
end constructor
constructor T( byval v as integer )
    n = v
end constructor
constructor T( byref s as const string )
    n = len( s ) * 100
end constructor

function Twice( byval v as integer ) as string
    return string( v * 2, "x" )
end function

sub Main_( )
    dim as T a = 5
    dim as T b = type<T>( 6 )
    dim as T c = T( 7 )
    dim as T d = Twice( 4 )
    print a.n
    print b.n
    print c.n
    print d.n
end sub
Main_( )
