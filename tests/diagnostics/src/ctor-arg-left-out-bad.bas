type W
	as long a, b, c
	declare constructor( byval x as long, byval y as long = 5, byval z as long = 6 )
end type
constructor W( byval x as long, byval y as long, byval z as long ) : a = x : b = y : c = z : end constructor
type V
	as long a, b
	declare constructor( byval x as long, byval y as long )
	declare constructor( byval x as string, byval y as long = 1, byval z as long )
end type
constructor V( byval x as long, byval y as long ) : a = x : end constructor
constructor V( byval x as string, byval y as long, byval z as long ) : a = z : end constructor
type P
	as long a, b, c
end type
dim as W q1 = W( , 1 )
dim as W ptr q2 = new W( , 1 )
print type<W>( , 1 ).a
print W( , 1 ).a
dim as W q3 = type( , 1 )
dim as W q4( 0 to 0 ) = { W( , 1 ) }
dim shared as W q5 = W( , 1 )
dim as V v1 = V( , 1 )
dim as V ptr v2 = new V( 1, )
print V( 1, ).a
dim as P p1 = type( 1, , 3 )
print type<P>( 1, , 3 ).a
dim as P ptr p2 = new P( 1, , 3 )
dim as P p3 = ( 1, , 3 )
dim as W q6 = W( 1, 2, 3, )
dim as W ptr q7 = new W( 1, 2, 3, )
dim as W q8 = ( 1, , 3 )

