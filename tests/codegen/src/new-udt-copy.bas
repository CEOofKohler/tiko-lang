'' 'new T( x )', 'T( x )' and 'type<T>( x )' over an x that is a T, where T has a copy constructor --
'' its own, or the one fbc writes because a field or the base has a constructor -- or a lone
'' constructor that x's own cast reaches. 'T( x )' over the implicit one was TKO0994.
dim shared nc as long, nd as long
type S1 : v as long : s as string : declare constructor( ) : declare destructor( ) : end type
constructor S1( ) : nc += 1 : v = 3 : end constructor
destructor S1( ) : nd += 1 : end destructor
type S2 extends S1 : k as long : end type
type C1 : v as long : declare constructor( ) : declare constructor( byref o as const C1 ) : declare destructor( ) : end type
constructor C1( ) : nc += 1 : v = 4 : end constructor
constructor C1( byref o as const C1 ) : nc += 1 : v = o.v + 100 : end constructor
destructor C1( ) : nd += 1 : end destructor
type N1 : v as long : declare constructor( byval n as long = 7 ) : declare operator cast( ) as long : end type
constructor N1( byval n as long ) : nc += 1 : v = n + 1000 : end constructor
operator N1.cast( ) as long : return v : end operator
type P0 : s as string : v as long : end type
type D0 : v as long : declare destructor( ) : end type
destructor D0( ) : nd += 1 : end destructor
sub sh( byref t as string, byval v as long ) : print t; v; nc; nd : nc = 0 : nd = 0 : end sub

scope
	dim a as S1, b as S2
	a.v = 21 : a.s = "a" : b.v = 22
	sh( "s", 0 )
	dim p as S1 ptr = new S1( a ) : sh( "new same", p->v ) : print p->s : delete p : sh( "del", 0 )
	p = new S1( b ) : sh( "new derived", p->v ) : delete p : sh( "del", 0 )
	p = new S1( *@a ) : sh( "new *p", p->v ) : delete p : sh( "del", 0 )
	print S1( a ).v; S1( a ).s; S1( b ).v : sh( "call", 0 )
end scope
sh( "end", 0 )
scope
	dim a as C1
	dim p as C1 ptr = new C1( a ) : sh( "own copy", p->v ) : delete p : sh( "del", 0 )
	print C1( a ).v : sh( "call", 0 )
end scope
sh( "end", 0 )
scope
	dim a as N1
	dim p as N1 ptr = new N1( a ) : sh( "cast", p->v ) : delete p
	print type<N1>( a ).v; N1( a ).v : sh( "call", 0 )
end scope
scope
	dim a as P0, d as D0
	a.v = 9 : a.s = "p" : d.v = 8
	dim b as P0 = P0( a ) : print b.v; b.s
	dim p as D0 ptr = new D0( d ) : sh( "dtor only", p->v ) : delete p : sh( "del", 0 )
end scope
sh( "end", 0 )
