'' A wide string appended in place to a fixed narrow string -- 'g &= w' over a 'zstring * N' or a
'' 'string * N' -- and to a wstring with no declared size, through a 'wstring ptr' or a 'byref as
'' wstring'. The first two were an internal error (TKO0994), the third appended nothing. The
'' zstring and wstring rows are fbc 1.10.1's. tiko's 'string * N' is padded with spaces and so
'' always full: a wide append leaves it as a narrow one does, and the value is still evaluated.
dim shared w as wstring * 12
dim shared wempty as wstring * 12
dim shared x as string
dim shared ncalls as integer
dim shared at as integer
w = "qrstuvwx" : x = "XY"

function Fw( ) as string
    ncalls += 1
    return "z"
end function
function Bump( ) as string
    at += 1
    return "z"
end function
function Idx( byval i as integer ) as integer
    ncalls += 1
    return i
end function

type Z
    p as long
    g as zstring * 8
    h as ubyte
    q as long
end type
type F
    p as long
    g as string * 4
    h as ubyte
    q as long
end type
type V
    p as long
    g as wstring * 8
    h as ushort
    q as long
end type
type A
    g( 0 to 2 ) as zstring * 8
    q as long
end type
type W1     '' a type that is a wstring
    t as wstring * 8 = "dw"
    declare operator cast( ) byref as wstring
end type
operator W1.cast( ) byref as wstring
    return t
end operator

sub showZ( byref n as string, byref v as Z )
    print n; " ["; v.g; "]"; v.p; v.h; v.q
    v.g = "ab"
end sub
sub showF( byref n as string, byref v as F )
    print n; " ["; v.g; "]"; v.p; v.h; v.q
end sub
sub showV( byref n as string, byref v as V )
    print n; " ["; str( v.g ); "]"; v.p; v.h; v.q
    v.g = "ab"
end sub

sub Plain( )
    dim g as zstring * 8, b as zstring * 20
    g = "ab" : g &= w : print "z ["; g; "]"
    g = "ab" : g += w : print "z += ["; g; "]"
    g &= w : print "z full ["; g; "]"
    b = "ab" : b &= w : print "z fits ["; b; "]"
    b = "ab" : b &= w & x : print "z concat ["; b; "]"
    b = "ab" : b &= x & w & 5 : print "z narrow first ["; b; "]"
    b = "ab" : b &= w & Fw( ) : print "z call ["; b; "]"
    b = "ab" : b &= wstr( "lit" ) : print "z literal ["; b; "]"
    b = "ab" : b &= wstr( 123 ) : print "z wstr ["; b; "]"
    b = "ab" : b &= mid( w, 2, 3 ) : print "z mid ["; b; "]"
    b = "ab" : b &= b & w : print "z self ["; b; "]"
    b = "ab" : b &= wempty : print "z empty ["; b; "]"
    b = "" : b &= w : print "z onto empty ["; b; "]"
    dim d as W1
    b = "ab" : b &= d : print "z cast ["; b; "]"
    b = chr( 200, 233 ) : b &= wstr( "c" ) : print "z high bytes"; len( b ); b[0]; b[1]; b[2]
    b = chr( 195, 169 ) : b &= wstr( "c" ) : print "z utf-8 bytes"; len( b ); b[0]; b[1]; b[2]
end sub

sub Fields( )
    dim v as Z
    v.p = 7 : v.h = 9 : v.q = -1 : v.g = "ab"
    v.g &= w : showZ( "field", v )
    v.g &= w & x : showZ( "field concat", v )
    v.g &= wstr( "cd" ) : showZ( "field short", v )
    with v
        .g &= w
    end with
    showZ( "with", v )
    dim p as Z ptr = @v
    p->g &= w & Fw( ) : showZ( "ptr field", v )
end sub

sub Elems( )
    dim a( 0 to 2 ) as zstring * 8
    a( 0 ) = "0" : a( 1 ) = "1" : a( 2 ) = "2"
    a( at + 1 ) &= w : print "elem ["; a( 0 ); "]["; a( 1 ); "]["; a( 2 ); "]"
    at = 0 : a( 1 ) = "1" : a( at ) &= wstr( "c" ) & Bump( ) : print "elem late ["; a( 0 ); "]["; a( 1 ); "]["; a( 2 ); "]"; at
    '' A call in the index: fbc 1.10.1 loses the element's length here and writes over the next one.
    a( Idx( 0 ) ) &= w : print "elem call ["; a( 0 ); "]["; a( 1 ); "]["; a( 2 ); "]"
    redim d( 0 to 2 ) as zstring * 8
    d( 0 ) = "0" : d( 1 ) = "1" : d( 2 ) = "2"
    d( at ) &= w & x : print "redim ["; d( 0 ); "]["; d( 1 ); "]["; d( 2 ); "]"
    dim u as A
    u.q = -1 : u.g( 0 ) = "0" : u.g( 1 ) = "1" : u.g( 2 ) = "2"
    u.g( at + 1 ) &= w : print "field elem ["; u.g( 0 ); "]["; u.g( 1 ); "]["; u.g( 2 ); "]"; u.q
end sub

sub AppendRef( byref l as wstring, byref z as zstring )
    l &= w & x
    z &= w & x
end sub

sub Ptrs( )
    dim b as zstring * 20, p as zstring ptr = @b
    b = "ab" : *p &= w : print "*zp ["; b; "]"
    b = "ab" : *p &= w & Fw( ) : print "*zp concat ["; b; "]"
    dim l as wstring * 20, q as wstring ptr = @l
    l = "ab" : *q &= w : print "*wp ["; str( l ); "]"
    l = "ab" : *q += w & x : print "*wp concat ["; str( l ); "]"
    l = "ab" : *q &= x : print "*wp narrow ["; str( l ); "]"
    l = "ab" : *q &= 5 : print "*wp number ["; str( l ); "]"
    l = "ab" : *q &= *q : print "*wp self ["; str( l ); "]"
    l = "ab" : *q &= wempty : print "*wp empty ["; str( l ); "]"
    l = "ab" : b = "ab" : AppendRef( l, b ) : print "byref ["; str( l ); "]["; b; "]"
end sub

sub Wides( )
    dim v as V
    v.p = 7 : v.h = 9 : v.q = -1 : v.g = "ab"
    v.g &= w : showV( "wide", v )
    v.g &= w & x : showV( "wide concat", v )
    v.g &= x & w : showV( "wide narrow first", v )
    v.g &= wstr( "c" ) & x & 5 : showV( "wide literal", v )
    v.g &= w & Fw( ) : showV( "wide call", v )
end sub

'' The first row is a narrow append; every wide one leaves the text as that does.
sub Fixed( )
    dim v as F
    v.p = 7 : v.h = 9 : v.q = -1
    v.g = "ab" : v.g &= "qrstuvwx" : showF( "fixed narrow", v )
    v.g = "ab" : v.g &= w : showF( "fixed", v )
    v.g = "ab" : v.g += w & x : showF( "fixed concat", v )
    ncalls = 0
    v.g = "ab" : v.g &= w & Fw( ) : showF( "fixed call", v ) : print "calls"; ncalls
    dim s as string * 6, a( 0 to 1 ) as string * 4, p as F ptr = @v
    s = "ab" : s &= wstr( "cd" ) : print "fixed var ["; s; "]"
    a( 0 ) = "AAAA" : a( 1 ) = "B" : a( Idx( 0 ) ) &= w : a( 1 ) &= w
    print "fixed elem ["; a( 0 ); "]["; a( 1 ); "]"
    p->g = "mnop" : p->g &= w : showF( "fixed ptr", v )
end sub

Plain( ) : Fields( ) : Elems( ) : Ptrs( ) : Wides( ) : Fixed( )
