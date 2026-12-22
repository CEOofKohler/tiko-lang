'' 'type<S1>( a )' over an S1 that holds a string is a copy of it, destroyed once.
type S1
    as string s
    as long n
end type
type T1
    as string s
    declare constructor( )
    declare constructor( byref as const T1 )
    declare destructor( )
end type
dim shared as long made, gone
constructor T1( ) : made += 1 : end constructor
constructor T1( byref o as const T1 ) : s = o.s : made += 1 : end constructor
destructor T1( ) : gone += 1 : end destructor
type X1 extends S1 : as long q : end type
type N1 : as S1 k : as long z : end type
sub show( byref s as const S1 ) : print s.s; s.n : end sub
function ret( byref s as S1 ) as S1 : return type<S1>( s ) : end function
sub go_( )
    dim as S1 a : a.s = "hey" : a.n = 4
    dim as X1 x : x.s = "ex" : x.n = 6
    dim as T1 t : t.s = "tee"
    dim as N1 n : n.k.s = "in"
    print type<S1>( a ).s; type<S1>( a ).n
    print type<S1>( x ).s & "!"
    print type<N1>( n ).k.s
    show type<S1>( a )
    dim as S1 c = type<S1>( a ) : c.s &= "2" : print a.s; " "; c.s
    c = type<S1>( x ) : c.s &= "3" : print x.s; " "; c.s
    print ret( a ).s
    dim as S1 ptr h = new S1( type<S1>( a ) ) : h->s &= "4" : print a.s; " "; h->s : delete h
    for i as long = 1 to 3 : print type<S1>( a ).s; : next : print
    print type<T1>( t ).s
end sub
go_( )
print made; gone
