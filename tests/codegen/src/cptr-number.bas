'' 'cptr( long, v )' and its kin.
enum E : a1 : a2 : end enum
dim as long i = 300
dim as double d = 2.5
dim as boolean b = true
dim as any ptr p = @i
print cptr( long, d ); cptr( ulong, -1 ); cptr( longint, "5" ); cptr( E, 1 ); cptr( integer, b )
print cptr( integer, p ) = cast( integer, p ); cptr( const long, i )
print cptr( ubyte, i )
print cptr( double, i ) / 8
print cptr( boolean, i )
