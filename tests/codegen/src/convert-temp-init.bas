type Z
	as long n
	declare constructor( byval v as long )
	declare destructor( )
end type
constructor Z( byval v as long ) : n = v : print "Z ctor" : end constructor
destructor Z( ) : print "Z dtor" : end destructor
type W
	as long a
	declare constructor( )
	declare constructor( byval v as long )
	declare constructor( byref o as Z )
	declare destructor( )
end type
constructor W( ) : print "W ctor" : end constructor
constructor W( byval v as long ) : a = v : print "W long" : end constructor
constructor W( byref o as Z ) : a = o.n + 100 : print "W Z" : end constructor
destructor W( ) : print "W dtor"; a : end destructor
type H
	as long g
	as W a = type<Z>( 1 )
end type
type HB
	as W b = Z( 2 )
end type
dim shared as W g1 = type<Z>( 3 )
sub test1( )
	dim as W x = type<Z>( 4 )
	static as W y = type<Z>( 5 )
	print x.a; y.a
	dim as W r( 0 to 0 ) = { type<Z>( 6 ) }
	dim as H h1
	dim as HB h2
	print r( 0 ).a; h1.a.a; h2.b.a; g1.a
end sub
test1( )
