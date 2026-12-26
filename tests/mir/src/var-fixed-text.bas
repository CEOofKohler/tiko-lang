'' 'var' of a fixed-length text is a STRING, or a USTRING: it takes more than the source's N.
type R
    as string * 3 s
    as ustring * 4 u
    as zstring * 4 z
end type
dim as string * 4 f = "abc" : dim as ustring * 4 x = "abc"
var a = f : a &= "1234" : print a; len( a )
var b = x : b &= "1234" : print str( b ); len( b )
dim as R r1 : r1.s = "abc" : r1.u = "abc" : r1.z = "abc"
var s = r1.s, u = r1.u, z = r1.z
s &= "xyz" : u &= "xyz" : z &= "xyz" : print s; "|"; str( u ); "|"; z
dim as string * 3 arr( 1 ) = { "abc", "def" }
var q = arr( 1 ) : q &= "g" : print q; "|"; arr( 1 )
sub t( )
    dim as const string * 3 l = "abc"
    for i as int32 = 0 to 1
        var m = l : m &= str( i ) : print m
    next
end sub
t( )
