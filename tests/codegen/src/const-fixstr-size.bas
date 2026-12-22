'' 'const zstring * N' and 'const string * N' keep their own N: see const-fixstr-size-run.test.
type T
  as long tag
  as const zstring * 9 z = "q"
  as const string * 3 s = "abc"
  as long tail = 7
end type
function bylen( byref s as const string ) as long
  return len( s )
end function
sub show( byval p as const zstring ptr )
  print *p; len( *p )
end sub
dim shared as const zstring * 40 a = "forty"
dim shared as const zstring * 5 b = "five"
dim shared as const string * 20 c = "xx"
dim shared as const string * 4 d = "yy"
dim shared as const zstring * 6 ar( 0 to 2 ) = { "one", "two", "three" }
dim shared as const zstring * 12 br( 0 to 1 ) = { "alpha", "beta" }
print sizeof( a ); sizeof( b ); sizeof( c ); sizeof( d ); sizeof( ar ); sizeof( br )
print len( a ); len( b ); len( c ); len( d ); "["; d; "]"; bylen( d )
print ar( 0 ); ar( 1 ); ar( 2 ); br( 0 ); br( 1 )
print sizeof( T ); offsetof( T, z ); offsetof( T, s ); offsetof( T, tail )
dim v as T
print v.z; v.s; v.tail
show( @a ) : show( @b )
dim as const zstring * 3 l1 = "ab"
dim as const zstring * 11 l2 = "abcdefghij"
dim as typeof( l1 ) l3 = "cd"
print l1; l2; l3; sizeof( l1 ); sizeof( l2 ); sizeof( l3 )
