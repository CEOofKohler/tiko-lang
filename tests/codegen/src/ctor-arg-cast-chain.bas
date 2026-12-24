type U
	as long v
	declare constructor( byval n as long )
	declare constructor( byref o as const U )
	declare destructor( )
end type
constructor U( byval n as long ) : v = n : print "U("; n; ") "; : end constructor
constructor U( byref o as const U ) : v = o.v : print "Ucopy "; : end constructor
destructor U( ) : : end destructor
type T
	as long v
	declare constructor( byref x as const U )
	declare destructor( )
end type
constructor T( byref x as const U ) : v = x.v : print "T "; : end constructor
destructor T( ) : : end destructor
type TB
	as long v
	declare constructor( byval x as U )
end type
constructor TB( byval x as U ) : v = x.v : print "TB "; : end constructor
type T2
	as long v
	declare constructor( byref x as const U )
	declare constructor( byref x as const T2 )
end type
constructor T2( byref x as const U ) : v = x.v : print "T2 "; : end constructor
constructor T2( byref x as const T2 ) : v = x.v : print "T2copy "; : end constructor
type T3
	as long v
	declare constructor( byref x as const U, byval k as long = 5 )
end type
constructor T3( byref x as const U, byval k as long = 5 ) : v = x.v + k : print "T3 "; : end constructor
type UD
	as double v
	declare constructor( byval n as double )
end type
constructor UD( byval n as double ) : v = n : end constructor
type TD
	as double v
	declare constructor( byref x as const UD )
end type
constructor TD( byref x as const UD ) : v = x.v : end constructor
type N : as double d : declare operator cast( ) as double : end type
operator N.cast( ) as double : return d : end operator
type NL : as long d : declare operator cast( ) as long : end type
operator NL.cast( ) as long : return d : end operator
type NS : as long d : declare operator cast( ) as string : end type
operator NS.cast( ) as string : return "7" : end operator
type M2 : as long d : declare operator cast( ) as long : declare operator cast( ) as double : end type
operator M2.cast( ) as long : return 1 : end operator
operator M2.cast( ) as double : return 2.5 : end operator
dim as N n1 : n1.d = 4
dim as NL nl1 : nl1.d = 3
dim as NS ns1
dim as M2 w2
dim shared as N n9 : n9.d = 4
function f( ) as T : return T( n9 ) : end function
dim as T ptr p = new T( n1 ) : print p->v : delete p
print T( n1 ).v
print type<T>( n1 ).v
dim as T t1 = T( n1 ) : print t1.v
dim as T tt = type( n1 ) : print tt.v
dim as TB ptr pb = new TB( n1 ) : print pb->v : delete pb
print type<TB>( n1 ).v
dim as T3 ptr p3 = new T3( n1 ) : print p3->v : delete p3
p3 = new T3( n1, 3 ) : print p3->v : delete p3
print T3( n1, 3 ).v
print type<T3>( n1 ).v
print f( ).v
