'' A 'string * N' field a field list leaves unset: spaces, as a plain 'dim', 'new T' and 'type<T>( )' give.
type FS2
	n as long
	s as string * 4
	m as long
end type
type FB0
	n as long
	s as string * 4
end type
type FD2 extends FB0
	declare constructor( )
end type
constructor FD2( )
	base( 9 )
end constructor
type FSB
	b0 as long : 3
	s as string * 3
	b1 as long : 5
end type
type IN2
	a as long
	f as FS2
	z as long
end type
function B_( byval p as ubyte ptr, byval k as long ) as string
	dim as string r
	for i as long = 0 to k - 1 : r &= iif( i > 0, " ", "" ) & str( p[i] ) : next
	return r
end function
dim shared g as FS2 = ( 7 )
sub go( )
	static h as FS2 = ( 8 )
	dim a as FS2
	dim x as FS2 = ( 7 )
	dim y as FS2 = ( 7, "ab" )
	dim p as FS2 ptr = new FS2( 7 )
	dim t as FS2 = type<FS2>( 7 )
	dim d as FD2
	dim b as FSB = ( 1 )
	dim i as IN2 = ( 1, ( 2 ), 3 )
	print "dim  "; B_( @a.s, 4 )
	print "list "; B_( @x.s, 4 ); x.n; x.m
	print "val  "; B_( @y.s, 4 ); y.m
	print "new  "; B_( @p->s, 4 ); p->n; p->m
	print "lit  "; B_( @t.s, 4 )
	print "base "; B_( @d.s, 4 ); d.n
	print "bits "; B_( @b.s, 3 ); b.b0
	print "gap  "; B_( @i.f.s, 4 ); i.f.n; i.z
	print "shr  "; B_( @g.s, 4 ); g.n
	print "stat "; B_( @h.s, 4 ); h.n
	delete p
end sub
go( )
