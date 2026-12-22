'' A type with no constructor is made with a value or with no parentheses, in a generic too.
type P1 : as long a : end type
type C1 : as long a : declare constructor( ) : end type
constructor C1( ) : a = 3 : end constructor
function mk( of T )( byval v as T ) as T ptr
    return new T( v )
end function
function one( of T )( ) as long
    return type<T>( ).a
end function
dim as long ptr a = new long( 4 ), b = mk( 5l ), e = new long
*e = 6
print *a; *b; *e; (new C1( ))->a; type<C1>( ).a; type<long>( 7 ); one( of C1 )( )
print *new boolean( true )
