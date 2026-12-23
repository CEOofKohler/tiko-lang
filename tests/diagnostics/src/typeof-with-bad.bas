'' See ../typeof-with-bad.test.
type T
	q as short
end type
type q9 as double
dim t1 as T
with t1
	dim a as typeof( .q9 )
	dim b as typeof( .nope )
	print sizeof( typeof( .nope ) )
end with
dim c as typeof( t1.nope )
dim d as typeof( .q )
