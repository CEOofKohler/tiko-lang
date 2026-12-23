'' ARRAYS OF OVER 4096 OBJECTS, wherever one can be: every element is constructed and destroyed once.
'' tiko built and destroyed none of them, silently (lowerelems.tiko). fbc 1.20's output.
dim shared as long nc, nd, bad
dim shared as any ptr lastp
type W
	v as long
	s as string
	declare constructor( )
	declare destructor( )
end type
constructor W( )
	v = 77 : s = "w" : nc += 1
end constructor
destructor W( )
	if (v <> 77) orelse (s <> "w") then bad += 1
	nd += 1
end destructor
type H
	b as long
	a( 0 to 4999 ) as W
end type
type S0
	t as string
end type
#macro rep( nm )
	print nm; nc; nd; bad : nc = 0 : nd = 0 : bad = 0
#endmacro
sub l1( )
	dim a( 0 to 4999 ) as W
	print a( 0 ).v; a( 4999 ).v; a( 4999 ).s
end sub
sub l2( byval k as long )
	for i as long = 1 to 2
		dim a( 1 to 50, 1 to 100 ) as W
		if k = i then exit sub
	next
end sub
sub l3( )
	dim h1 as H, h2 as H
	h2 = h1
	dim h3 as H = h1
	print h3.a( 4999 ).s; h2.a( 4999 ).v
end sub
sub l4( )
	static a( 0 to 4999 ) as W
	print a( 4999 ).v; a( 4999 ).s
end sub
sub l5( )
	dim p as H ptr = new H
	print p->a( 4999 ).v
	delete p
	dim q as W ptr = new W[5000]
	print q[4999].v
	delete[] q
end sub
function l6( byval k as long ) as string
	dim a( 0 to 4999 ) as S0
	a( 4999 ).t = "tail" & k
	return a( 4999 ).t
end function
sub l7( )
	dim a( 0 to 4999 ) as W = { W( ), W( ) }
	print a( 1 ).v; a( 4999 ).v
end sub
sub l8( )
	redim a( 0 to 4999 ) as W
	print a( 4999 ).v
	erase a
end sub
l1( ) : rep( "local" )
l2( 2 ) : rep( "loop exit" )
l3( ) : rep( "field copy" )
l4( ) : l4( ) : rep( "static" )
l5( ) : rep( "new" )
print l6( 3 ) : rep( "implicit" )
l7( ) : rep( "listed" )
l8( ) : rep( "redim" )
sub fin( ) destructor 65535
	print "end"; nc; nd; bad
end sub
dim shared g( 0 to 4999 ) as W
dim shared gh as H
dim m( 0 to 4999 ) as W
print g( 0 ).v; g( 4999 ).v; g( 4999 ).s; gh.a( 4999 ).v; m( 4999 ).v; nc
