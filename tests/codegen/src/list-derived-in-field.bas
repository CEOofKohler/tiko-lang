'' A list's object of a derived type over a field that holds a string: the field takes its base
'' part, and the values after it keep their places.
dim shared as long made, gone
type W1
	s as string
	n as long
end type
type W2 extends W1
	m as long
	declare constructor( byval as long )
	declare destructor( )
end type
constructor W2( byval x as long ) : s = "hi" : n = x : m = x * 10 : made += 1 : end constructor
destructor W2( ) : gone += 1 : end destructor
type HL
	w as W1
	c as long
end type
type HA
	a( 0 to 1 ) as W1
	c as long
end type
type HH
	b( 0 to 1 ) as HL
	z as long
end type
dim shared as long v : v = 5
dim shared as W2 w2v = W2( 8 )
function fw( ) as W2 : return W2( 6 ) : end function
type FD
	h as HL = ( type<W2>( v ), 7 )
	k as HL = ( type<W2>( 3 ) )
	j as HA = ( { W2( 1 ), w2v }, 4 )
end type
sub show( byref x as HL ) : print x.w.s; x.w.n; x.c : end sub

scope
	dim x1 as HL = ( type<W2>( v ), 7 ) : show( x1 )
	dim x2 as HL = ( W2( v ), 7 ) : show( x2 )
	dim x3 as HL = ( w2v, 7 ) : show( x3 )
	dim x4 as HL = ( fw( ), 7 ) : show( x4 )
	dim x5 as HL = ( ( w2v ), 7 ) : show( x5 )
	dim x6 as HL = ( type<W1>( type<W2>( v ) ), 7 ) : show( x6 )
	dim x7 as HL = ( type<W2>( v ) ) : show( x7 )
	dim e( 0 to 2 ) as HL = { ( type<W2>( v ), 7 ), ( w2v, 6 ) }
	show( e( 0 ) ) : show( e( 1 ) ) : show( e( 2 ) )
	dim a as HA = ( { W2( 1 ), w2v }, 4 )
	print a.a( 0 ).s; a.a( 0 ).n; a.a( 1 ).s; a.a( 1 ).n; a.c
	dim n as HA ptr = new HA( { w2v }, 3 )
	print n->a( 0 ).s; n->a( 0 ).n; "["; n->a( 1 ).s; "]"; n->a( 1 ).n; n->c
	delete n
	dim h as HH = ( { ( w2v, 1 ), ( W2( 2 ), 2 ) }, 9 )
	show( h.b( 0 ) ) : show( h.b( 1 ) ) : print h.z
	dim f as FD
	show( f.h ) : show( f.k ) : print f.j.a( 0 ).n; f.j.a( 1 ).s; f.j.a( 1 ).n; f.j.c
	print w2v.s; w2v.n; w2v.m
end scope
print made - gone
