'' An element of an array, or what a pointer points at, is no constant for a static initialiser:
'' fbc's 11. 'type( 1, s[ 0 ] )' was TKO0994.
type T : a as long : b as long : end type
type P : z as zstring ptr : end type
dim shared s as string, zp as zstring ptr, g( 0 to 1 ) as long, lp as long ptr
sub f( )
	static q1 as T = type( 1, s[ 0 ] )
	static q2 as T = ( 1, zp[ 0 ] )
	static q3 as long = *lp
	static q4 as long = lp[ 1 ]
end sub
dim shared h1 as T = type( 1, s[ 0 ] )
dim shared h2 as T = type( 1, g( 0 ) )
dim ok1 as T = type( 1, zp[ 0 ] )
