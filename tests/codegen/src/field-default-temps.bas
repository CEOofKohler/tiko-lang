'' The temporaries of a type's field defaults end after its last field.
type W1
	n as long
	declare constructor( )
	declare constructor( byval as long )
	declare destructor( )
end type
constructor W1( ) : print "W1;"; : end constructor
constructor W1( byval x as long ) : print "W1"; x; ";"; : n = x : end constructor
destructor W1( ) : print "~W1"; n; ";"; : end destructor
function gg( byref x as W1 ) as string : print "gg"; x.n; ";"; : return "s" & x.n : end function
type IN2
	a as string = gg( W1( 1 ) )
	b as string = gg( W1( 2 ) )
end type
type OU
	p as string = gg( W1( 3 ) )
	i as IN2
	w as W1
	q as string = gg( W1( 4 ) )
	declare constructor( )
end type
constructor OU( ) : print "body;"; : end constructor
scope
	dim z as IN2
	print z.a; z.b
	dim r as OU ptr = new OU
	print r->p; r->i.a; r->i.b; r->q
	delete r
	print
end scope
