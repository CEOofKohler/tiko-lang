'' A field list over a type with a field default, in every form: fbc 1.10.1's error 7 (1 for QS) on each marked line.
type Q
	a as long
	b as long = 5
end type
type QS
	a as long
	s as string
	b as long = 5
end type
type H
	q as Q = ( 1, 2 )               '' 12
end type
dim as Q ptr r = new Q( 1, 2 )      '' 14
dim as Q y = type<Q>( 3, 4 )        '' 15
dim as Q z = ( 1, 2 )               '' 16
dim as QS ptr w = new QS( 1, "a", 2 ) '' 17
type D3 extends Q
	declare constructor( )
end type
constructor D3( )
	base( 1, 2 )                    '' 22
end constructor
type D4 extends QS
	declare constructor( )
end type
constructor D4( )
	base( 1, "a", 2 )               '' 28
end constructor
