type P
	as long a, b
end type
type D
	as long a, b
end type
dim as P q
dim as D d
dim as long k = 1
q = iif( k, type( 1, 2 ), d )
q = iif( k, type( 1, 2, 3 ), q )
var v = iif( k, type( 1, 2 ), q )
print iif( k, type( 1, 2 ), q ).a
