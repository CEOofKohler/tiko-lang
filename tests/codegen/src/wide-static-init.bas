'' A static wide text's units, and a ustring's beside it: 'wstring' is the target's wchar.
dim shared as wstring * 8 g1 = "ab"
dim shared as wstring * 8 g2 = wstr( "ab" ) & "c"
dim shared as wstring * 4 ga( 0 to 1 ) = { "ab", "cde" }
dim shared as ustring * 4 gu = "ab"
type P
    as wstring * 4 w
    as long n
end type
dim shared as P gp = ( "xy", 7 )
sub s( )
    static as wstring * 8 q = "abc"
    print "static"; len( q ); q[0]; q[2]
end sub
print "g1"; len( g1 ); g1[0]; g1[1]; g1[2]
print "g2"; len( g2 ); g2[2]
print "ga"; len( ga( 0 ) ); len( ga( 1 ) ); ga( 1 )[2]
print "gu"; len( gu ); gu[1]
print "gp"; len( gp.w ); gp.w[1]; gp.n
s( )
