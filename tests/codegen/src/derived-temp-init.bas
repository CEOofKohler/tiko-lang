type A1                                 '' a copy constructor
	as long n
	declare constructor( )
	declare constructor( byref o as const A1 )
	declare destructor( )
end type
constructor A1( ) : print "A1 ctor" : end constructor
constructor A1( byref o as const A1 ) : n = o.n : print "A1 copy" : end constructor
destructor A1( ) : print "A1 dtor"; n : end destructor
type A2 extends A1
	declare constructor( byval v as long )
	declare destructor( )
end type
constructor A2( byval v as long ) : n = v : print "A2 ctor" : end constructor
destructor A2( ) : print "A2 dtor" : end destructor

type B1                                 '' none: its bytes are taken
	as long n
	declare constructor( )
	declare constructor( byval v as long )
	declare destructor( )
end type
constructor B1( ) : print "B1 ctor" : end constructor
constructor B1( byval v as long ) : n = -v : print "B1 long" : end constructor
destructor B1( ) : print "B1 dtor"; n : end destructor
type B2 extends B1
	declare constructor( byval v as long )
	declare destructor( )
end type
constructor B2( byval v as long ) : n = v : print "B2 ctor" : end constructor
destructor B2( ) : print "B2 dtor" : end destructor

type S1                                 '' a string field, nothing declared
	as long n
	as string s
end type
type S2 extends S1
	declare constructor( byval v as long )
	declare destructor( )
end type
constructor S2( byval v as long ) : n = v : s = "s" & v : end constructor
destructor S2( ) : print "S2 dtor "; s : end destructor

type Q                                  '' a field with a constructor
	as long z = 3
	declare constructor( )
	declare destructor( )
end type
constructor Q( ) : print "Q ctor" : end constructor
destructor Q( ) : print "Q dtor" : end destructor
type F1
	as long n
	as Q f
end type
type F2 extends F1
	declare constructor( byval v as long )
	declare destructor( )
end type
constructor F2( byval v as long ) : n = v : print "F2 ctor" : end constructor
destructor F2( ) : print "F2 dtor" : end destructor

type H
	as long g
	as A1 a = type<A2>( 5 )
end type
type HB
	as B1 b = type<B2>( 6 )
end type
function giveA( byval v as long ) as A1
	function = type<A2>( v )
end function

sub locals( )
	print "-- A" : dim as A1 a = type<A2>( 1 ) : print a.n
	print "-- B" : dim as B1 b = type<B2>( 2 ) : print b.n
	print "-- S" : dim as S1 s = type<S2>( 3 ) : print s.s
	print "-- F" : dim as F1 f = type<F2>( 4 ) : print f.n; f.f.z
	print "-- end"
end sub
sub others( )
	print "-- field" : dim as H h1 : dim as HB h2 : print h1.a.n; h2.b.n
	print "-- array" : dim as A1 r( 0 to 1 ) = { type<A2>( 7 ) } : print r( 0 ).n
	print "-- result" : print giveA( 8 ).n
	print "-- end"
end sub
sub stat( )
	static as A1 a = type<A2>( 9 )
	static as B1 b = type<B2>( 10 )
	static as S1 s = type<S2>( 11 )
	print a.n; b.n; " "; s.s
end sub
dim shared as A1 ga = type<A2>( 12 )
dim shared as B1 gb = type<B2>( 13 )
dim shared as S1 gst = type<S2>( 14 )
dim shared as A1 gr( 0 to 1 ) = { type<A2>( 15 ) }
print ga.n; gb.n; " "; gst.s; gr( 0 ).n
locals( )
others( )
stat( )
stat( )
print "-- exit"
