type U
	as long a, b
	declare constructor( byval x as long = 7, byval y as long = 8 )
end type
constructor U( byval x as long, byval y as long ) : a = x : b = y : end constructor
type S
	as string s, z
	as long n
	declare constructor( )
	declare constructor( byval a as long, byref t as string = "deft", byval b as long = 6 )
	declare constructor( byref a as string, byval t as string = "bv", byval b as long = 3 )
end type
constructor S( ) : end constructor
constructor S( byval a as long, byref t as string, byval b as long ) : s = t : n = a * 10 + b : end constructor
constructor S( byref a as string, byval t as string, byval b as long ) : z = a : s = t : n = b : end constructor
type Z
	as string s
	declare constructor( byval a as long, byref t as const zstring = "dz", byval p as zstring ptr = @"dp", byval b as long = 6 )
end type
constructor Z( byval a as long, byref t as const zstring, byval p as zstring ptr, byval b as long ) : s = t & "/" & *p & "/" & b & "/" & a : end constructor
type W
	as string s
	declare constructor( byval a as long, byref t as const wstring = wstr( "dw" ), byval b as long = 6 )
end type
constructor W( byval a as long, byref t as const wstring, byval b as long ) : s = t & "/" & b & "/" & a : end constructor
type V
	as long r
	declare constructor( byval a as long, byref x as const U = U( 1, 2 ), byval b as long = 6 )
	declare constructor( byval a as string, byval x as U = type( 3, 4 ), byval b as long = 6 )
end type
constructor V( byval a as long, byref x as const U, byval b as long ) : r = a * 1000 + x.a * 100 + x.b * 10 + b : end constructor
constructor V( byval a as string, byval x as U, byval b as long ) : r = 5000 + x.a * 100 + x.b * 10 + b : end constructor
type D extends S
	declare constructor( )
	declare constructor( byval k as long )
end type
constructor D( ) : base( 1, , 9 ) : end constructor
constructor D( byval k as long ) : base( "q", , k ) : end constructor
type F
	as S f1 = S( 1, , 9 )
	as V f2 = V( 2, , 9 )
	as U f3 = U( , 5 )
end type
dim shared as V gv = V( 1, , 9 )
dim shared as V gw = V( "a", , 9 )
dim shared as U gu = U( , 3 )
sub lc1( )
	static as V sv = V( 1, , 7 )
	static as U su = U( , 4 )
	dim as S a = S( 1, , 9 ), b = S( "x", , 9 ), c = type<S>( 2, , 8 )
	print sv.r; su.a; su.b
	print a.s; a.n; " "; b.s; b.z; b.n; " "; c.s; c.n
	sv.r += 1 : su.a += 1
end sub
lc1( ) : lc1( )
dim as S t1 = S( 1, , 9 ), t2( 0 to 1 ) = { S( 3, , 9 ), S( "y", , 4 ) }
print t1.s; t1.n; t2( 0 ).s; t2( 0 ).n; t2( 1 ).s; t2( 1 ).z; t2( 1 ).n
dim as Z z1 = Z( 1, , , 9 ), z2 = Z( 1, , @"q" ), z3 = Z( 1, "w", , 9 ) : print z1.s : print z2.s : print z3.s
dim as Z ptr pz = new Z( 1, , , 9 ) : print pz->s : delete pz
dim as W w1 = W( 1, , 9 ) : print w1.s : print W( 2, , 8 ).s
dim as V v1 = V( 1, , 9 ), v2 = V( "a", , 9 ) : print v1.r; v2.r; gv.r; gw.r; gu.a; gu.b
dim as D d1, d2 = D( 4 ) : print d1.s; d1.n; d2.s; d2.z; d2.n
dim as F ff : print ff.f1.s; ff.f1.n; ff.f2.r; ff.f3.a; ff.f3.b
dim as V ptr pv = new V( 3, , 9 ) : print pv->r : delete pv
dim as S ptr ps = new S( "m", , 9 ) : print ps->s; ps->z; ps->n : delete ps
print type<V>( 4, , 9 ).r; type<S>( "x", , 9 ).s; S( 5, , 9 ).n; S( 5, , 9 ).s
print U( , 9 ).a; type<U>( , 9 ).b
print W( 1 ).s; V( "a" ).r; V( "a", U( 5, 6 ), 1 ).r
