'' A var-len string field filled by 'new T( ... )' and 'base( ... )' -- tiko's own list (discussion #9).
type P
	a as long
	s as string
	b as long
end type
type N
	p as P
	u as ustring
	c as long
end type
type D extends P
	declare constructor( byref t as string )
end type
constructor D( byref t as string )
	base( 7, t, 8 )
end constructor
type B
	p as P
	c as long
end type
type E extends B
	declare constructor( byref t as string )
end type
constructor E( byref t as string )
	base( ( 9, t, 10 ), 11 )
end constructor

sub go( )
	dim as string s1 = "abc"
	s1 &= "def"
	dim as P ptr q = new P( 1, s1, 2 )
	print "n"; q->a; " "; q->s; q->b
	delete q
	q = new P( 3, s1 )
	print "s"; q->a; " "; q->s; q->b
	delete q
	dim as N ptr n = new N( ( 4, s1, 5 ), "uu", 6 )
	print "x"; n->p.a; " "; n->p.s; n->p.b; " "; n->u; n->c
	delete n
	dim as ubyte buf( 0 to 63 )
	for i as integer = 0 to 63 : buf( i ) = &hCC : next
	dim as P ptr pp = new( @buf( 0 ) ) P( 12, s1, 13 )
	print "p"; pp->a; " "; pp->s; pp->b
	pp->s = ""
	dim as string t = "xyz"
	t &= "123"
	dim as D dd = D( t )
	dim as E ee = E( t )
	t = "changed"
	print "b"; dd.a; " "; dd.s; dd.b
	print "e"; ee.p.a; " "; ee.p.s; ee.p.b; ee.c
	for i as integer = 1 to 2000
		dim as P ptr r = new P( i, s1 & str( i ), i )
		if i = 2000 then print "l"; r->a; " "; r->s; r->b
		delete r
	next
end sub
go( )
print "done"
