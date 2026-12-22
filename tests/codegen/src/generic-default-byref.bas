'' 'byref r as T = type<T>( )' in a generic procedure: the temporary is built for the call and
'' destroyed once after it.
type C0
    as long a
    declare constructor( )
    declare destructor( )
end type
constructor C0( )
    a = 7
    print "C0+"
end constructor
destructor C0( )
    print "C0-"
end destructor

type D0
    as string s
    declare constructor( )
    declare destructor( )
end type
constructor D0( )
    s = "hi"
    print "D0+"
end constructor
destructor D0( )
    print "D0- "; s
end destructor

type S0
    as string s
    as long n
end type
type P0
    as long a, b
end type

sub rc( of T )( byref r as T = type<T>( ) )
    print "in"; r.a
end sub
sub rs( of T )( byref r as const T = type<T>( ) )
    print "in "; r.s
end sub
sub vs( of T )( byval r as T = type<T>( ) )
    print "in "; r.s
end sub
sub rn( of T )( byref r as T = type<T>( 5 ) )
    print "in"; r
end sub
sub rt( of T )( byref r as T = type<T>( "ab" ) )
    print "in "; r
end sub
sub rp( of T )( byref r as T = type<T>( 1, 2 ) )
    print "in"; r.a; r.b
end sub

rc( of C0 )( )
rs( of D0 )( )
rs( of D0 )( )
vs( of D0 )( )
rs( of S0 )( )
rn( of long )( )
rn( of double )( )
rt( of string )( )
rp( of P0 )( )
dim as C0 x
x.a = 3
rc( of C0 )( x )
print "end"
