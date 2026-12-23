'' ELEMENT LOOPS AND THEIR EDGES: sizes around the unrolling limit and the old 4096, construction
'' and destruction order, lists with gaps, copied string, object and class fields, early exits.
dim shared as long nc, nd, bad, ord, lastd
type W
	v as long
	s as string
	id as long
	declare constructor( byval n as long = 77 )
	declare constructor( byref o as const W )
	declare destructor( )
end type
constructor W( byval n as long )
	v = n : s = "w" & n : nc += 1 : id = nc
end constructor
constructor W( byref o as const W )
	v = o.v : s = o.s : nc += 1 : id = nc
end constructor
destructor W( )
	if s <> "w" & v then bad += 1
	if (nd > 0) andalso (id <> lastd - 1) then ord += 1
	lastd = id : nd += 1
end destructor
type D extends object
	t as string = "init"
	q as long = 5
	declare virtual function nm( ) as string
end type
function D.nm( ) as string
	return t & q
end function
type FS
	n as long
	t( 0 to 99 ) as string
	u( 0 to 99, 0 to 1 ) as D
	d( 1 to 70 ) as W
end type
#macro rep( nm )
	print nm; nc; nd; bad; ord : nc = 0 : nd = 0 : bad = 0 : ord = 0
#endmacro
#macro sized( n )
	sub z##n( )
		dim a( 0 to n - 1 ) as W
		dim as long sum
		for i as long = 0 to n - 1 : sum += a( i ).v : next
		print n; sum;
	end sub
	z##n( ) : rep( " sized" )
#endmacro
sized( 1 )
sized( 64 )
sized( 65 )
sized( 4096 )
sized( 4097 )
sub rows( )
	dim a( 0 to 2, 0 to 99 ) as W = { { W( 1 ), W( 2 ) }, { W( 3 ) }, { W( 4 ) } }
	print a( 0, 1 ).v; a( 0, 2 ).v; a( 0, 99 ).v; a( 1, 0 ).v; a( 1, 99 ).v; a( 2, 0 ).v; a( 2, 99 ).v
	static b( 0 to 199 ) as W = { W( 9 ) }
	print b( 0 ).v; b( 199 ).v
end sub
rows( ) : rep( "rows" )
sub cp( )
	dim x as FS
	x.t( 0 ) = "a" : x.t( 99 ) = "z" : x.u( 99, 1 ).t = "uu" : x.u( 99, 1 ).q = 8
	dim y as FS = x, z as FS
	z = x
	x.t( 99 ) = "changed" : x.u( 99, 1 ).t = "changed"
	print y.t( 0 ); y.t( 99 ); z.t( 99 ); y.u( 99, 1 ).nm( ); z.u( 99, 1 ).nm( ); y.u( 0, 0 ).nm( ); y.d( 70 ).v
end sub
cp( ) : print nc; nd; bad : nc = 0 : nd = 0 : bad = 0 : ord = 0
function ret( byval k as long ) as long
	do
		dim a( 0 to 99 ) as W
		if k = 0 then return a( 99 ).v
		k -= 1
		if k = 1 then continue do
		scope
			dim b( 0 to 99 ) as W
			if k = 0 then exit do
		end scope
	loop
	return -1
end function
print ret( 0 ); ret( 3 ); : print nc; nd; bad
