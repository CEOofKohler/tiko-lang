'' See ../scalar-as-ptr-warn.test.
enum E : e1 : e2 : end enum
type U : i as integer : end type
sub t( byval p as long ptr, byval n as long = 0 ) : end sub
sub tz( byval p as zstring ptr ) : end sub
sub ta( byval p as any ptr ) : end sub
sub tu( byval p as U ptr ) : end sub
sub tp( byval p as sub( ) ) : end sub
type M
	x as integer
	declare sub q( byval p as long ptr )
end type
sub M.q( byval p as long ptr ) : end sub
dim as integer i = 1
dim as ulongint ul
dim as E en
dim as M mm
dim as long lg
const z = 0
const five = 5
t 1, 5
t( 1 )
t i
t( i )
t 0
t z
t five
t en
t e2
t e1
t ul
t( i + 1 )
t( cint( 5 ) )
t( cint( 0 ) )
t( cast( long ptr, 5 ) )
tz 5
ta( 5 )
tu i
tp i
mm.q( 5 )
mm.q 5
t( iif( i, 1, 2 ) )
t( -1 )
t( 1 = 2 )
t( @lg )
tz( "a" )
tz "a"
dim as integer ptr ip
swap ip, i
swap i, ip
swap ip, ip
