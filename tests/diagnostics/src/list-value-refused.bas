'' A value whose type cannot go into its field: fbc's 24, wherever the list stands.
type T
	a as long
	b as long
end type
type PT
	a as long
	p as long ptr
end type
type FS
	a as long
	z as zstring * 8
end type
type GT
	z as long
	t as T
end type
type U
	d as double
	e as double
end type
type VS
	a as long
	s as string
end type
dim shared as T q, qa( 0 to 1 )
dim shared as PT pq
dim shared as FS fq
dim shared as GT g
dim shared as U u1
dim shared as long i
dim shared as long ptr lp
dim shared as string s
sub f( byval x as T ) : end sub
sub fd( byval x as T = type( 1, "x" ) ) : end sub
type DF
	t as T = type( 1, "x" )
end type
function r1( ) as T : return type( 1, s ) : end function
function r2( ) as T : function = type( 1, "x" ) : end function

q = type( 1, "x" )
q = type( 1, s )
q = type( 1, lp )
q = type( 1, u1 )
q = type( u1 )
qa( 0 ) = type( "x", 1 )
f( type( 1, "x" ) )
g = type( 7, ( 1, "x" ) )
g = type( 7, type( 1, s ) )
pq = type( 1, "x" )
pq = type( 1, 1.5 )
fq = type( 1, 2 )
fq = type( 1, lp )
dim d1 as T = type( 1, "x" )
dim d2( 0 to 1 ) as T = { type( 1, s ) }
dim n1 as T ptr = new T( type( 1, "x" ) )
dim d3 as T = type( u1 )
'' only tiko takes a list here at all
dim v1 as VS = ( 1, lp )

'' what fits
q = type( 1, 2.5 )
q = type( 1, asc( "x" ) )
pq = type( 1, @i )
pq = type( 1, 0 )
fq = type( 1, "x" )
fq = type( 1, s )
g = type( 7, ( 1, 2 ) )
g = type( 7, q )
q = type( 1 )
dim v2 as VS = ( 1, 2 )
