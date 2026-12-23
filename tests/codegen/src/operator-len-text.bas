'' An 'operator len' that answers TEXT is a call like any other: its result prints, joins, compares
'' and is assigned. tiko stopped on TKO0994. The type's name and other types keep the intrinsic.
type T
	as integer value
end type
operator len( byref a as T ) as string
	return "LEN " & a.value
end operator
enum E
	k = 1
end enum
sub show( byref s as const string )
	print "["; s; "]"
end sub
dim a as T = ( 1 )
dim s as string = len( a )
print s; "|"; len( a ); "|"; len( (a) ) & "!"
show( len( a ) )
if len( a ) = "LEN 1" then print "same"
print len( T ); len( k ); sizeof( a ); len( "abc" ); len( s )
for i as long = 1 to 3
	a.value = i
	s += len( a )
next
print s
