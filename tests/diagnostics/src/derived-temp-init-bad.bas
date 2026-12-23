type W1
	as long n
	declare constructor( )
	declare constructor( byref o as const W1 )
end type
constructor W1( ) : end constructor
constructor W1( byref o as const W1 ) : n = o.n : end constructor
type W2 extends W1
	declare constructor( byval v as long )
end type
constructor W2( byval v as long ) : n = v : end constructor
type Z
	as long n
end type
dim as W1 a = type<W2>( 5, 6 )
dim as W1 b = type<W2>( "a" )
dim as W1 c = type<Z>( 5 )
