type P : as long x : end type
type S1 : as string s : end type
type C
	as long v
	declare constructor( )
	declare constructor( byval n as long )
end type
constructor C( ) : end constructor
constructor C( byval n as long ) : v = n : end constructor
enum EE : e1 : end enum
type H : as long a( 0 to 1 ) : end type
dim shared as long arr( 0 to 2 ) = { 4, 5, 6 }
dim shared as double da( 0 to 1 )
dim shared as string sa( 0 to 1 )
dim shared as P pa( 0 to 1 )
dim shared as C ca( 0 to 1 )
dim shared as S1 s1a( 0 to 1 )
dim shared as long m2( 0 to 1, 0 to 1 )
dim shared as H h1
dim shared as long dy( )
redim dy( 0 to 1 )
dim as long n : dim as string s : dim as P pv : dim as C cv : dim as S1 sv : dim as EE ev
dim as long q1 = arr( )
static as long q2 = arr( )
dim as long q3( 0 to 0 ) = { arr( ) }
var q4 = arr( )
n = arr( )
n = ( arr( ) )
n += arr( )
s = sa( )
pv.x = arr( )
n = arr( ) + 1
n = iif( n = 0, arr( ), 1 )
print arr( )
if arr( ) then n = 1
dim as C c1 = type( ca( ) )
function f( ) as long
	return arr( )
end function
