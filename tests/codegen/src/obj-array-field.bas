'' A FIXED ARRAY OF A TYPE THAT IS LAID OUT LATE. 'object' is declared at the end of the unit, so a
'' type that extends it, or holds one that does, has no layout in the first round.
dim shared as long made, gone

type O extends object
    dim as long v = 7
    declare constructor( )
    declare virtual destructor( )
    declare virtual function who( ) as string
end type
constructor O( ) : made += 1 : end constructor
destructor O( ) : gone += 1 : end destructor
function O.who( ) as string : return "O" & v : end function

type D extends O
    dim as string s = "d"
    declare function who( ) as string override
end type
function D.who( ) as string : return "D" & v & s : end function

'' no 'extends' of its own: it only HOLDS one
type Wrap
    dim as ubyte b = 1
    dim as O one
end type

type H1
    dim as long a = 1
    dim as O arr( 0 to 2 )
    dim as long z = 9
end type
type H2
    dim as ubyte a = 2
    dim as D arr( 1 to 2, 0 to 1 )
    dim as ubyte z = 8
end type
type H3
    dim as Wrap w( 0 to 1 )
    dim as ubyte z = 5
end type
type H4                                 '' arrays of arrays of it, through a type with no object of its own
    dim as ubyte a = 3
    dim as H1 h( 0 to 1 )
    dim as short z = 4
end type
type H5 extends object                  '' the holder is one too
    dim as O arr( 0 to 1 )
    dim as long z = 6
end type
type H6 extends H1                      '' the array is in the base
    dim as long y = 12
end type
type H7 field = 1
    dim as ubyte a = 1
    dim as O arr( 0 to 1 )
    dim as ubyte z = 2
end type
type Bare extends object
    dim as long n
end type
type H8                                 '' nothing to construct but the table pointer
    dim as ubyte a
    union
        dim as long u( 0 to 3 )
        dim as double q
    end union
    dim as Bare arr( 0 to 1 )
    dim as ubyte z
end type
type H9                                 '' a dynamic array is its descriptor and never waits
    dim as O arr( any )
    dim as long z = 3
end type

#define SZ( T, f ) print #T; sizeof( T ); offsetof( T, f )

sub use1( )
    dim as H1 x : print "="; x.a; x.arr( 0 ).v; x.arr( 2 ).v; x.z; " "; x.arr( 1 ).who( )
    x.arr( 2 ).v = 70 : print "="; x.z; " "; x.arr( 2 ).who( )
    dim as H1 y = x : print "="; y.arr( 2 ).v; y.z
    dim as H2 m : m.arr( 2, 1 ).s = "last" : print "="; m.a; m.z; " "; m.arr( 2, 1 ).who( ); " "; m.arr( 1, 0 ).who( )
    dim as H3 w : print "="; w.w( 1 ).b; w.w( 1 ).one.v; w.z
    dim as H4 h : h.h( 1 ).arr( 2 ).v = 5 : print "="; h.a; h.h( 0 ).arr( 2 ).v; h.h( 1 ).arr( 2 ).v; h.h( 1 ).z; h.z
    dim as H5 k : print "="; k.arr( 1 ).v; k.z
    dim as H6 e : print "="; e.arr( 2 ).v; e.z; e.y
    dim as H7 p : print "="; p.a; p.arr( 1 ).v; p.z
    dim as H8 b : b.arr( 1 ).n = 4 : b.z = 1 : print "="; b.arr( 0 ).n; b.arr( 1 ).n; b.z
    dim as H9 dy : redim dy.arr( 0 to 2 ) : print "="; dy.arr( 2 ).v; dy.z
end sub

sub use2( )
    dim as H1 ptr np = new H1 : print "="; np->arr( 2 ).v; np->z : delete np
    dim as H1 ptr na = new H1[3] : print "="; na[2].arr( 2 ).v; na[2].z : delete[] na
    static as H1 st : print "="; st.arr( 1 ).v; st.z
    dim as H1 la( 0 to 1 ) : print "="; la( 1 ).arr( 2 ).v; la( 1 ).z
end sub

SZ( O, v ) : SZ( D, s ) : SZ( Wrap, one )
SZ( H1, z ) : SZ( H2, z ) : SZ( H3, z ) : SZ( H4, z ) : SZ( H5, z ) : SZ( H6, y ) : SZ( H7, z ) : SZ( H8, z ) : SZ( H9, z )
use1( ) : print "made"; made; " gone"; gone
made = 0 : gone = 0
use2( ) : print "made"; made; " gone"; gone
