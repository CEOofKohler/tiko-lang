type P
	as long a, b
end type
type C
	as long a
	as string s
	declare constructor( byval x as long = 0, byval y as long = 0 )
	declare constructor( byref o as const C )
	declare operator let( byref o as const C )
	declare destructor( )
end type
constructor C( byval x as long, byval y as long ) : a = x * 10 + y : s = "s" & a : print "ctor "; s : end constructor
constructor C( byref o as const C ) : a = o.a : s = o.s : print "copy "; s : end constructor
operator C.let( byref o as const C ) : a = o.a : s = o.s : print "let "; s : end operator
destructor C( ) : print "dtor "; s : end destructor

dim shared as long k = 1
sub show( byref z as const C ) : print "show "; z.s : end sub
function give( byref z as const C ) as P
	dim as P q = ( z.a, 1 )
	return iif( k, type( 5, 6 ), q )
end function
sub run1( )
	dim as P q = ( 7, 8 ), arr( 0 to 1 )
	q = iif( k, type( 1, 2 ), q )
	print q.a; q.b
	q = iif( k, q, type( 3, 4 ) )
	print q.a; q.b
	q = iif( k = 0, type( 1, 2 ), type( 3, 4 ) )
	print q.a; q.b
	arr( k ) = iif( k, (iif( k = 0, q, type( 9, 9 ) )), q )
	print arr( 1 ).a; arr( 1 ).b
	dim as P d = iif( k, type( 5, 5 ), q )
	print d.a; d.b
end sub
sub run2( )
	dim as C c1
	c1 = iif( k, type( 1, 2 ), c1 )
	c1 = iif( k = 0, type( 3, 4 ), c1 )
	show( iif( k, type( 5, 6 ), c1 ) )
	with give( c1 ) : print .a; .b : end with
end sub
run1( )
run2( )
