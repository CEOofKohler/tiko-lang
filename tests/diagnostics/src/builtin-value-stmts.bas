type T
    as long z, a
end type
dim as T v
dim as string s = "abc"
dim as double d
print offsetof( v, a )
print offsetof( T, b )
print offsetof( long, a )
print offsetof( T )
print 1
len( s )
sin( d )
cast( long, d )
mid( s, 1 )
chr( 65 )
peek( @d )
mid( s, 1 ) = "x"
space( 2 )
hex( 5 )
trim( s )
print .len
d = ..cvi
const w = 24
dim as integer<w> q1
dim as integer<v.z> q2
dim as integer<d> q3
dim as integer<"32"> q4
dim as long n = 1
len( n )
abs( n )
str( s )
strptr( s )
rgb( 1, 2, 3 )
