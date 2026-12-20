'' 'w &= <chain>' over a wstring target: the chain is built first, then appended. Every line is
'' fbc 1.10.1's. A chain with a wide term did not compile (TKO0994); '*p &= w' appended nothing.
type T
    as wstring * 20 f
    as wstring ptr p
end type
type Cw
    as wstring * 20 f
    declare operator cast( ) byref as wstring
end type
operator Cw.cast( ) byref as wstring
    return f
end operator
type Fx
    as string * 3 a
    as string * 4 b
end type

dim shared as wstring * 20 gw

function G( ) as wstring ptr
    static as wstring * 8 r = "g!"
    print "G ";
    return @r
end function
function N( ) as string
    print "N ";
    return "nn"
end function
function Chg( ) as wstring ptr
    static as wstring * 8 r = "r"
    gw = "new"
    return @r
end function
function Idx( ) as integer
    print "I ";
    return 1
end function

sub Show( byref t as string, byref v as wstring )
    print t & " " & len( v ) & " [" & str( v ) & "]"
end sub
sub ByR( byref a as wstring, byref b as wstring )
    a &= b & "q" & a
    a &= b
end sub

dim as wstring * 20 w = "ab", x = "cd", lw = "-"
dim as string s = "sv"
dim as zstring * 8 z = "zv"
dim as string * 3 f3 = "fff"
dim as integer i = 42

lw &= w & x : Show( "wide wide", lw )
lw = "-" : lw += w + x : Show( "plus", lw )
lw = "-" : lw &= w & x & w : Show( "three", lw )
lw = "-" : lw &= ( w & x ) & ( s & x ) : Show( "parens", lw )
lw = "-" : lw &= w & "lit" : Show( "wide literal", lw )
lw = "-" : lw &= "lit" & w : Show( "literal wide", lw )
lw = "-" : lw &= s & w : Show( "string wide", lw )
lw = "-" : lw &= w & s : Show( "wide string", lw )
lw = "-" : lw &= z & w : Show( "zstring wide", lw )
lw = "-" : lw &= s & s : Show( "narrow", lw )
lw = "-" : lw &= "a" & s & w & "c" & s : Show( "five", lw )
lw = "-" : lw &= i & w & 1.5 & true : Show( "numbers", lw )
lw = "-" : lw &= w & wchr( 66 ) & mid( x, 2 ) & ucase( w ) : Show( "functions", lw )
lw = "-" : lw &= iif( i > 1, w, x ) & x : Show( "iif", lw )
lw = "-" : lw &= lw & x : Show( "self first", lw )
lw = "-" : lw &= x & lw & s & lw : Show( "self twice", lw )
lw = "-" : lw &= lw : Show( "self alone", lw )
lw = "0123456789" : lw &= w & "0123456789" & x : Show( "cut", lw )
lw = "0123456789012345678" : lw &= w & x : Show( "full", lw )
lw = "-" : lw = w & ( x & s ) : Show( "assign parens", lw )

'' A 'string * N' has no terminator: the field behind it is not part of it.
dim as Fx v
v.a = "fff" : v.b = "GGGG"
lw = "-" : lw &= v.a : Show( "fixed", lw )
lw = "-" : lw &= v.a & w : Show( "fixed wide", lw )
lw = "-" : lw &= w & v.a : Show( "wide fixed", lw )
lw = v.a : Show( "fixed assign", lw )
lw = v.a & w : Show( "fixed chain assign", lw )

'' The calls of the chain, and what they change.
lw = "-" : lw &= *G( ) & N( ) & w : Show( "calls", lw )
gw = "old" : gw &= w & *Chg( ) : Show( "target changed", gw )
gw = "old" : lw = "-" : lw &= gw & *Chg( ) : Show( "term changed", lw )

'' No declared capacity: a pointer, a byref parameter.
dim as wstring * 40 buf = "p"
dim as wstring ptr p = @buf
*p &= w & x : Show( "ptr chain", *p )
*p = "p" : *p &= w & s & "l" : Show( "ptr mixed", *p )
*p = "p" : *p &= *p & w & *p : Show( "ptr self", *p )
*p = "p" : *p &= w : Show( "ptr wide", *p )
*p = "p" : *p &= i : Show( "ptr number", *p )
*p = "p" : *p &= *p : Show( "ptr itself", *p )
*p = "p" : *p &= trim( w ) : Show( "ptr trim", *p )
*p = "p" : w = "" : *p &= w : w = "ab" : Show( "ptr empty", *p )
*p = "p" : p[0] &= w & x : Show( "ptr index", *p )
lw = "-" : ByR( lw, w ) : Show( "byref", lw )

dim as T t1
t1.f = "-" : t1.f &= w & s & t1.f : Show( "field", t1.f )
t1.p = p : *p = "p" : *t1.p &= w & x : Show( "field ptr", *t1.p )
dim as wstring * 12 a( 0 to 2 )
a( 1 ) = "e" : a( Idx( ) ) &= w & x : Show( "element", a( 1 ) )
a( i - 41 ) &= s & a( 1 ) : Show( "element self", a( 1 ) )
dim as Cw c
c.f = "cc"
lw = "-" : lw &= c & w : Show( "cast", lw )
