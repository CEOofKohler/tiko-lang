'' A wide string assigned to a 'string * N': N bytes, no terminator, and nothing written after them.
'' The last character was lost and the byte after the string -- the next field, the next element --
'' became 0. fbc 1.10.1 gives the same text and the same neighbours; its 'string * N' is padded with
'' NULs where tiko's is padded with spaces, so T( ) shows either as '.'.
function T( byref s as string ) as string
    dim as string r = s
    for i as integer = 0 to len( r ) - 1
        if (r[i] = 0) orelse (r[i] = 32) then r[i] = asc( "." )
    next
    return "[" & r & "]"
end function

dim shared w as wstring * 12
dim shared wshort as wstring * 12
dim shared wexact as wstring * 12
dim shared wempty as wstring * 12
w = "qrstuvwx" : wshort = "ab" : wexact = "mnop"

function Fw( ) as string
    return "z"
end function
function Idx( byval i as integer ) as integer
    return i
end function

type U
    x as long
    g as string * 4
    y as long
end type
type Z
    x as long
    g as zstring * 5
    h as ubyte
    y as long
end type
type B      '' bytes hard against the text
    g as string * 4
    h( 0 to 3 ) as ubyte
end type
type A
    x as long
    g( 0 to 2 ) as string * 4
    y as long
end type
type D
    x as long = 1
    g as string * 4 = w
    y as long = 2
end type
type D2
    g as string * 4 = wshort
    k as string * 4 = wexact
    y as long = 2
end type
type D3
    g as string * 4 = w & Fw( )
    y as long = 2
end type

sub show( byref n as string, byref v as U )
    print n; " "; T( v.g ); v.x; v.y
end sub

sub Assign( )
    dim v as U
    v.x = 7 : v.y = -1
    v.g = w : show( "long", v )
    v.g = wshort : show( "short", v )
    v.g = wexact : show( "exact", v )
    v.g = wempty : show( "empty", v )
    v.g = w & Fw( ) : show( "concat call", v )
    v.g = wshort & Fw( ) : show( "concat call short", v )
    v.g = wstr( 123456 ) : show( "wstr", v )
    v.g = mid( w, 2 ) : show( "mid", v )
    v.g = wstr( "lit" ) & "eral" : show( "literal", v )
    dim pw as wstring ptr = @w
    v.g = *pw : show( "pointer", v )
    with v
        .g = w
    end with
    show( "with", v )
    dim p as U ptr = @v
    p->g = wexact : show( "ptr field", v )
    p->g = w : show( "ptr field long", v )
end sub

sub Bytes( )
    dim v as B
    for i as integer = 0 to 3 : v.h( i ) = 200 + i : next
    v.g = w : print "bytes "; T( v.g ); v.h( 0 ); v.h( 1 ); v.h( 2 ); v.h( 3 )
end sub

sub Zs( )
    dim v as Z
    v.x = 7 : v.h = 9 : v.y = -1
    v.g = w : print "zstring "; T( v.g ); v.x; v.h; v.y
    v.g = wshort : print "zstring "; T( v.g ); v.x; v.h; v.y
    v.g = wexact : print "zstring "; T( v.g ); v.x; v.h; v.y
    dim q as zstring * 5 = w : print "zstring dim "; T( q )
end sub

sub Elem( )
    dim v as A
    v.x = 7 : v.y = -1
    v.g( 0 ) = "AAAA" : v.g( 1 ) = "BBBB" : v.g( 2 ) = "CCCC"
    v.g( Idx( 1 ) ) = w
    print "field elem "; T( v.g( 0 ) ); T( v.g( 1 ) ); T( v.g( 2 ) ); v.x; v.y
    v.g( 2 ) = w & Fw( )
    print "field elem "; T( v.g( 0 ) ); T( v.g( 1 ) ); T( v.g( 2 ) ); v.x; v.y
    dim s( 0 to 2 ) as string * 4
    s( 0 ) = "AAAA" : s( 1 ) = "BBBB" : s( 2 ) = "CCCC"
    s( Idx( 0 ) ) = w
    print "elem "; T( s( 0 ) ); T( s( 1 ) ); T( s( 2 ) )
    s( 1 ) = wexact
    print "elem "; T( s( 0 ) ); T( s( 1 ) ); T( s( 2 ) )
    dim i( 0 to 2 ) as string * 4 = { w, wshort, w & Fw( ) }
    print "elem init "; T( i( 0 ) ); T( i( 1 ) ); T( i( 2 ) )
    redim dd( 0 to 2 ) as string * 4
    dd( 0 ) = "AAAA" : dd( 1 ) = "BBBB" : dd( 2 ) = "CCCC"
    dd( Idx( 1 ) ) = w
    print "redim "; T( dd( 0 ) ); T( dd( 1 ) ); T( dd( 2 ) )
end sub

sub Decl( )
    dim a1 as string * 4 = w
    dim a2 as string * 4 = wshort
    dim a3 as string * 4 = wexact
    dim a4 as string * 4 = w & Fw( )
    dim a5 as string * 4 = wempty
    dim a6 as string * 1 = w
    print "dim "; T( a1 ); T( a2 ); T( a3 ); T( a4 ); T( a5 ); T( a6 )
    static st as string * 4
    st = w
    print "static "; T( st )
    dim as string * 4 x1, x2
    x1 = "1111" : x2 = "2222"
    x1 = w : print "pair "; T( x1 ); T( x2 )
    x2 = wexact : print "pair "; T( x1 ); T( x2 )
end sub

sub Defaults( )
    dim v as D
    print "default "; T( v.g ); v.x; v.y
    dim v2 as D2
    print "default "; T( v2.g ); T( v2.k ); v2.y
    dim v3 as D3
    print "default call "; T( v3.g ); v3.y
    dim n as D ptr = new D
    print "default new "; T( n->g ); n->x; n->y
    delete n
    dim ar( 0 to 1 ) as D
    print "default array "; T( ar( 0 ).g ); ar( 0 ).y; T( ar( 1 ).g ); ar( 1 ).x; ar( 1 ).y
end sub

'' 'read' reaches the same runtime function, from wide data.
sub Rd( )
    dim v as U
    v.y = -1
    read v.g : print "read "; T( v.g ); v.y
end sub
data wstr( "readmore" )

Assign( ) : Bytes( ) : Zs( ) : Elem( ) : Decl( ) : Defaults( ) : Rd( )
