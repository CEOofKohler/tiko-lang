'' 'typeof' of a chain with a wide part is a WSTRING, as long as the text where that is known, or a USTRING.
const W = wchr( 66 )
dim as string s = "s" : dim as wstring * 9 v = "v" : dim as ustring u = "u"
dim as typeof( W & 7 ) x : x = W & 7 : print sizeof( x ); len( x )
dim as typeof( v & s ) ptr p : print sizeof( *p )
print sizeof( typeof( W ) ); sizeof( typeof( wstr( "abc" ) ) ); sizeof( typeof( W & s ) ); sizeof( typeof( v ) ); sizeof( typeof( W & 7 & "ab" ) )
print sizeof( typeof( u & W ) ) > 2; sizeof( typeof( "a" & s ) )
function f( ) as long
    const L = wstr( "in" )
    dim as typeof( L & "x" ) y
    static as typeof( L ) z
    return sizeof( y ) * 100 + sizeof( z )
end function
print f( )
dim shared as typeof( W + "xyz" ) sh
print sizeof( sh )
type R : a as typeof( W & "q" ) : end type
print sizeof( R )
