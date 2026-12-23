'' A list over an array of constructed objects: every element is built once, in order.
type W1
	s as string
	n as long
	declare constructor( )
	declare constructor( byval as long )
	declare constructor( byref as const W1 )
	declare destructor( )
end type
constructor W1( ) : n = 77 : s = "d" : print "ctor;"; : end constructor
constructor W1( byval x as long ) : n = x : s = "v" & x : print "ctor"; x; ";"; : end constructor
constructor W1( byref o as const W1 ) : n = o.n + 100 : s = o.s & "c" : print "copy"; n; ";"; : end constructor
destructor W1( ) : print "dtor"; n; s; ";"; : end destructor

type P
	z as long
	a( 0 to 1 ) as W1
end type
'' no constructor of its own, but a string and a default
type D
	t as string
	k as long = 5
end type
type HH
	x( 0 to 2 ) as W1 = { 1, 2 }
	declare constructor( )
end type
constructor HH( ) : print "HH" : end constructor
type HK
	x( 0 to 2 ) as W1 = { W1( 4 ) }
	y as long
end type

sub locals( )
	dim x( 0 to 2 ) as W1 = { W1( 1 ) }
	print x( 0 ).n; x( 1 ).n; x( 2 ).n; " "; x( 2 ).s
	dim g( 0 to 1, 0 to 1 ) as W1 = { { 3 }, { W1( 4 ), 5 } }
	print g( 0, 0 ).n; g( 0, 1 ).n; g( 1, 0 ).n; g( 1, 1 ).n
end sub
sub nested( )
	dim y as P
	dim x( 0 to 2 ) as P = { y }
	print x( 0 ).a( 1 ).n; x( 1 ).a( 1 ).n; x( 2 ).a( 0 ).n
end sub
sub statics( )
	static x( 0 to 2 ) as W1 = { W1( 6 ) }
	print x( 0 ).n; x( 1 ).n; x( 2 ).n; " "; x( 1 ).s
end sub
sub implicit( )
	dim y as D
	y.t = "yy" : y.k = 6
	dim x( 0 to 2 ) as D = { y }
	static z( 0 to 2 ) as D = { D( ) }
	print x( 0 ).t; x( 0 ).k; " "; x( 1 ).t; x( 1 ).k; x( 2 ).k; z( 0 ).k; z( 2 ).k
end sub

dim shared q( 0 to 1, 0 to 2 ) as W1 = { { W1( 8 ) }, { W1( 9 ), W1( 10 ) } }
print q( 0, 0 ).n; q( 0, 2 ).n; q( 1, 1 ).n; q( 1, 2 ).n
locals( ) : print
nested( ) : print
statics( ) : statics( )
implicit( )
scope
	dim h as HH
	print h.x( 0 ).n; h.x( 1 ).n; h.x( 2 ).n
end scope
print
dim r as HK ptr = new HK
print r->x( 0 ).n; r->x( 2 ).n
delete r
print
