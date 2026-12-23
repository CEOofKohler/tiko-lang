type U
	as long v
	declare constructor( byval n as long )
	declare constructor( byval n as double )
end type
constructor U( byval n as long ) : v = n : end constructor
constructor U( byval n as double ) : v = n + 100 : end constructor
type U3
	as string v
	declare constructor( byref n as string )
end type
constructor U3( byref n as string ) : v = n : end constructor
type T
	as long v : as string s
	declare constructor( byref x as const U )
end type
constructor T( byref x as const U ) : v = x.v : end constructor
type UL
	as long v
	declare constructor( byval n as long )
end type
constructor UL( byval n as long ) : v = n : end constructor
type TS
	as long v : as string s
	declare constructor( byref x as const UL )
end type
constructor TS( byref x as const UL ) : v = x.v : end constructor
type T4
	as string v
	declare constructor( byref x as const U3 )
end type
constructor T4( byref x as const U3 ) : v = x.v : end constructor
type N : as double d : declare operator cast( ) as double : end type
operator N.cast( ) as double : return d : end operator
type NB : as double d : declare operator cast( ) as byte : end type
operator NB.cast( ) as byte : return d : end operator
type NS : as long d : declare operator cast( ) as string : end type
operator NS.cast( ) as string : return "7" : end operator
type NZ : as long d : declare operator cast( ) as zstring ptr : end type
operator NZ.cast( ) as zstring ptr : return @"8" : end operator
dim as N n1 : n1.d = 4
dim as NB nb1 : nb1.d = 3
dim as NS ns1 : dim as NZ nz1
print type<T>( n1 ).v
print T( n1 ).v
print type<T>( nb1 ).v
print T( nb1 ).v
dim as T ptr p = new T( nb1 ) : 
print type<TS>( n1 ).v
print TS( n1 ).v
dim as TS ptr p2 = new TS( n1 )
dim as TS q = TS( n1 ) : print q.v
print type<TS>( nb1 ).v
print type<T4>( ns1 ).v
print T4( ns1 ).v
dim as T4 ptr p4 = new T4( ns1 ) : 
print type<T4>( nz1 ).v
print T4( nz1 ).v
print type<T4>( n1 ).v
print type<TS>( ns1 ).v

