type N0 : z as long : end type
type U : a as long : declare constructor( byval n as N0 ) : declare constructor( ) : end type
constructor U( ) : end constructor
constructor U( byval n as N0 ) : end constructor
type TB : a as long : declare constructor( byval x as U ) : end type
constructor TB( byval x as U ) : a = x.a : end constructor
type T3 : a as long : declare constructor( ) : declare constructor( byval x as long, byval y as long = 5, byval z as long ) : end type
constructor T3( ) : end constructor
constructor T3( byval x as long, byval y as long, byval z as long ) : a = x + y + z : end constructor
type P3 : a as long : b as long : c as long : end type
type T2 : a as long : declare constructor( ) : declare constructor( byval n as long ) : declare constructor( byref n as string ) : end type
constructor T2( ) : end constructor
constructor T2( byval n as long ) : a = n : end constructor
constructor T2( byref n as string ) : a = 1 : end constructor
sub v2( byval x as T2 ) : end sub
dim shared as long l
scope : dim as TB t1 = 4 : end scope
scope : dim as TB t1 = "a" : end scope
scope : dim as T3 q( 0 to 0 ) = { ( 1, , 3 ) } : end scope
scope : dim as P3 q( 0 to 0 ) = { ( 1, , 3 ) } : end scope
print T2( @l ).a
scope : dim as T2 q = T2( @l ) : end scope
scope : dim as T2 ptr q = new T2( @l ) : end scope
v2( T2( @l ) )
scope : dim as T3 q( 0 to 1 ) = { T3( 1, , 3 ), type( 1, , 3 ) } : end scope
