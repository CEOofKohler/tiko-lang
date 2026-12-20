'' H5 stage 2: strings while compiling. The runtime's string calls run in the interpreter over the
'' program's own 24-byte descriptors, so a string constant initialised by a call, a number computed
'' through string code, and a fixed-length string (or a UDT field of one, narrow or wide) set by a
'' call are computed before the program runs. Each is printed beside the same calls made at run
'' time; the two columns must agree. fbc refuses every declaration marked '11' as error 11.

function Nm( byval k as integer ) as string
    return "n" & k & "abcdefghij"
end function

function Pad( byref s as string, byval w as integer ) as string
    return right( space( w ) & s, w )
end function

'' Every whitelisted call once: concatenation, chr, string, space, left, mid, right, trim, ucase,
'' lcase, str of an integer.
function Name_( byval k as integer ) as string
    dim as string s = "item" & k
    s = s + "-" + chr( 65 + k ) + string( 2, "x" ) + space( 1 )
    return ucase( left( s, 3 ) ) + lcase( mid( s, 2, 4 ) ) + right( s, 2 ) + trim( "  t  " ) + str( k ) + ltrim( "  l" ) + rtrim( "r  " )
end function

function Hash( byref s as string ) as ulong
    dim as ulong h = 2166136261
    for i as integer = 0 to len( s ) - 1
        h = (h xor s[i]) * 16777619
    next
    return h
end function

function Score( byval k as integer ) as integer
    dim as string n = Name_( k )
    return len( n ) * 1000 + instr( n, "M" ) * 100 + asc( n, 2 ) + valint( " 12x" ) + vallng( "-7" )
end function

'' Comparisons, a zstring * N appended to, a string * N padded with spaces, instr from a start.
function Cmp( ) as integer
    dim as string a = "abc", b = "abd"
    dim as zstring * 8 z = "zz"
    z &= "y"
    dim as string * 4 f = "q"
    return iif( a < b, 1, 0 ) + iif( a = "abc", 10, 0 ) + iif( b > a, 100, 0 ) + len( z ) * 1000 + len( f & "" ) * 10000 + instr( 3, "abcabc", "bc" ) * 100000
end function

'' Wide: wstr, wchr, a narrow source appended, a wstring * 4 truncated, a wide value made narrow.
function WCount( byval k as integer ) as integer
    dim as wstring * 32 w = wstr( "ab" ) & wchr( 66 + k )
    w &= "zz"
    dim as wstring * 4 t = w
    dim as string back = w
    return len( w ) * 1000 + w[1] * 10 + len( t ) + len( back ) * 100000 + iif( w = "abDzz", 1000000, 0 )
end function

'' A wide value cut to a string * N: all N characters, and the next element untouched.
function WFix( byval k as integer ) as string
    dim as wstring * 16 w = wstr( "qrstuvwx" ) & k
    dim as string * 4 f( 0 to 1 )
    f( 1 ) = "MNOP"
    f( 0 ) = w
    dim as string * 4 g = w
    return f( 0 ) & f( 1 ) & g
end function

type Rec
    as zstring * 8 z
    as long n
    as string * 5 f
end type

function MkRec( byval k as integer ) as Rec
    dim as Rec r
    r.z = "hi" & k
    r.n = len( r.z )
    r.f = "ab"
    return r
end function

type WRec
    as wstring * 6 w
    as long n
end type

function MkW( byval k as integer ) as WRec
    dim as WRec r
    r.w = "w" & k
    r.n = len( r.w )
    return r
end function

const C1 = Nm( 1 )                                                  '' 11
const C2 as string = Nm( 2 ) & "-" & Pad( "x", 4 )                  '' 11
const C3 = ucase( "abc" )                                           '' 11: one argument
const C4 = string( 3, "0" ) & left( "hello", 2 ) & trim( "  m  " ) & mid( "abcdef", 2, 3 )   '' 11
const C5 = C1 & C3 & chr( 0 ) & "z"                                  '' 11: C1 is no constant to fbc
const K1 = Score( 3 )                                               '' 11
const H1 = Hash( Name_( 5 ) )                                       '' 11
const M1 = Cmp( )                                                   '' 11
const WK = WCount( 2 )                                              '' 11
const WF = WFix( 2 )                                                '' 11
dim shared z1 as zstring * 8 = Nm( 4 )                              '' 11
dim shared f1 as string * 6 = Nm( 6 )                               '' 11
dim shared w1 as wstring * 8 = Nm( 5 )                              '' 11
dim shared r1 as Rec = MkRec( 7 )                                   '' 11
dim shared ra( 1 ) as Rec = { MkRec( 1 ), MkRec( 22 ) }             '' 11
dim shared wr as WRec = MkW( 42 )                                   '' 11

sub T( )
    static z3 as zstring * 8 = Nm( 8 )                              '' 11
    print "static "; z3; "|"; left( Nm( 8 ), 7 )
end sub

print "const "; C1; "|"; C2; "|"; C3; "|"; C4; "|"; len( C5 ), Nm( 1 ); "|"; Nm( 2 ) & "-" & Pad( "x", 4 ); "|"; ucase( "abc" ); "|"; string( 3, "0" ) & left( "hello", 2 ) & trim( "  m  " ) & mid( "abcdef", 2, 3 )
print "name "; Name_( 3 )
print "score"; K1; Score( 3 )
print "hash "; H1, Hash( Name_( 5 ) )
print "cmp  "; M1; Cmp( )
print "wide "; WK; WCount( 2 )
print "wide fixed "; WF; "|"; WFix( 2 )
T( )
dim as string * 6 lf = Nm( 6 )
dim as wstring * 8 lw = Nm( 5 )
print "fixed "; z1; "|"; f1; "|"; str( w1 ), left( Nm( 4 ), 7 ); "|"; lf; "|"; str( lw )
dim as Rec lr = MkRec( 7 )
print "rec "; r1.z; r1.n; "|"; r1.f; "|", lr.z; lr.n; "|"; lr.f; "|"
print "recs "; ra( 0 ).z; ra( 1 ).z; ra( 1 ).n, MkRec( 1 ).z; MkRec( 22 ).z; MkRec( 22 ).n
dim as WRec lwr = MkW( 42 )
print "wrec "; str( wr.w ); wr.n, str( lwr.w ); lwr.n
