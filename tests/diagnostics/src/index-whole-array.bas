type T
	as long v( 0 to 3 )
	as zstring * 8 z
	as long ptr g( 0 to 1 )
end type
dim as long arr( 0 to 3 )
dim as long dy( )
redim dy( 0 to 3 )
dim as long ptr pa( 0 to 1 )
dim as zstring * 8 z, za( 0 to 1 )
dim as T t1
dim as long i = 1, n
dim as long ptr p = @arr( 0 )
p[i] = 1
pa( 0 ) = p
pa( 0 )[i] = 2
t1.g( 0 ) = p
t1.g( 0 )[i] = 3
n = z[0] + za( 1 )[0] + t1.z[0]
arr[i] = 3
arr[i] += 3
n = arr[i]
dim as long q = arr[2]
dy[i] = 3
pa[i] = p
t1.v[i] = 3
print arr[i]
sub f( a( ) as long )
	a[1] = 3
end sub
