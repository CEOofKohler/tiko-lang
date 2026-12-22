type P1 : as long a : end type
enum E1 : aa : bb : end enum
function mk( of T )( ) as T ptr
    return new T( )
end function
function one( of T )( ) as T
    return type<T>( )
end function
dim as any ptr p
p = new long( )
p = new boolean( )
p = new string( )
p = new E1( )
p = new long ptr( )
print type<long>( )
print type<string>( )
dim as long x = type( )
p = new long
p = new long( 0 )
p = mk( of long )( )
print one( of long )( )
