'' A type argument inferred from an EXPRESSION INTRINSIC -- 'H( len( s ) )', 'gg += len( s )'.
'' Each name is the exact overload a 'dim as T' picks, so the TYPE is compared, not the value.
function TN overload ( byval x as byte ) as string : return "byte" : end function
function TN overload ( byval x as ubyte ) as string : return "ubyte" : end function
function TN overload ( byval x as short ) as string : return "short" : end function
function TN overload ( byval x as ushort ) as string : return "ushort" : end function
function TN overload ( byval x as long ) as string : return "long" : end function
function TN overload ( byval x as ulong ) as string : return "ulong" : end function
function TN overload ( byval x as integer ) as string : return "integer" : end function
function TN overload ( byval x as uinteger ) as string : return "uinteger" : end function
function TN overload ( byval x as longint ) as string : return "longint" : end function
function TN overload ( byval x as ulongint ) as string : return "ulongint" : end function
function TN overload ( byval x as single ) as string : return "single" : end function
function TN overload ( byval x as double ) as string : return "double" : end function
function TN overload ( byref x as string ) as string : return "string" : end function
function TN overload ( byref x as ustring ) as string : return "ustring" : end function
function TN overload ( byval x as long ptr ) as string : return "long ptr" : end function

function H( of T )( byval a as T ) as string
    dim as T v = a
    return TN( v )
end function

dim as string s = "abc"
dim as ustring u = "uu"
dim as zstring * 8 z = "zz"
dim as wstring * 8 w = "xyz"
dim as integer arr( 1 to 3 )
dim as long l = -5
dim as ulong ulo = 6
dim as single f = 2.5
dim as double d = 2.25
dim as ubyte ub = 7
dim as ulongint ul = 9
dim as boolean bb = true

print "len "; H( len( s ) ); " "; H( len( w ) ); " "; H( sizeof( l ) ); " "; H( len( integer ) )
print "asc "; H( asc( s ) ); " "; H( asc( z ) ); " "; H( asc( w ) ); " "; H( asc( u ) )
print "val "; H( val( s ) ); " "; H( valint( s ) ); " "; H( vallng( s ) ); " "; H( valuint( s ) ); " "; H( cvi( s ) )
print "str "; H( chr( 65 ) ); " "; H( str( 5 ) ); " "; H( str( d ) ); " "; H( hex( l ) ); " "; H( str( u ) )
print "abs "; H( abs( l ) ); " "; H( abs( ub ) ); " "; H( abs( ul ) ); " "; H( abs( f ) ); " "; H( int( d ) ); " "; H( frac( f ) )
print "sgn "; H( sgn( l ) ); " "; H( sgn( d ) ); " "; H( sgn( -4 ) ); " "; H( sgn( 2.5 ) )
print "sqr "; H( sqr( d ) ); " "; H( sqr( f ) ); " "; H( sqr( l ) ); " "; H( atan2( f, f ) ); " "; H( atan2( f, d ) )
print "pos "; H( ubound( arr ) ); " "; H( lbound( arr ) ); " "; H( instr( s, "b" ) ); " "; H( instr( 2, s, "b" ) ); " "; H( instrrev( s, "b" ) )
print "sub "; H( left( s, 1 ) ); " "; H( mid( z, 2 ) ); " "; H( ucase( s ) ); " "; H( trim( u ) ); " "; H( left( u, 1 ) )
print "iif "; H( iif( bb, 1, 2 ) ); " "; H( iif( bb, d, f ) ); " "; H( iif( bb, s, "x" ) ); " "; H( iif( bb, l, ul ) ); " "; H( iif( bb, l, false ) )
print "bit "; H( bit( l, 1 ) ); " "; H( bitset( ul, 1 ) ); " "; H( csign( ul ) ); " "; H( cunsg( l ) ); " "; H( varptr( l ) ); " "; H( peek( @l ) )

'' AN UNTYPED CONST is its initialiser's type, a typed one its own; 'peek( T, p )' is T.
const CK = 4
const CD = 2.5
const CS = "hi"
const CN = -7
const CU = 3000000000
const CH = &hFF
const CE = CK * 2
const CF = CK + CD
const as byte CB = 1
const as single CSG = 1.5
const as ulong CUL = 9
dim as any ptr p = @l
print "con "; H( CK ); " "; H( CD ); " "; H( CS ); " "; H( CN ); " "; H( CU ); " "; H( CH ); " "; H( CE ); " "; H( CF ); " "; H( CB ); " "; H( CSG ); " "; H( CUL )
print "cfn "; H( sgn( CK ) ); " "; H( abs( CK ) ); " "; H( sqr( CK ) ); " "; H( cunsg( CK ) ); " "; H( sgn( CD ) ); " "; H( cunsg( CB ) ); " "; H( csign( CUL ) ); " "; H( len( CS ) )
print "pk1 "; H( peek( integer, p ) ); " "; H( peek( long, p ) ); " "; H( peek( ubyte, p ) ); " "; H( peek( byte, p ) ); " "; H( peek( short, p ) ); " "; H( peek( ushort, p ) )
print "pk2 "; H( peek( ulong, p ) ); " "; H( peek( longint, p ) ); " "; H( peek( ulongint, p ) ); " "; H( peek( uinteger, p ) ); " "; H( peek( single, p ) ); " "; H( peek( double, p ) ); " "; H( peek( typeof( l ), p ) )
