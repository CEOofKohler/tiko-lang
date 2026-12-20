'' 'select case k : case G( 9 ) : case 5', where G changes k: which subjects show the change.
'' A plain variable does ("new"); a field, an element, '*p', a byref one, an expression is a copy
'' ("old"). And 'case F( 9 ) to F( 10 )' leaves the second value alone where the first one fails.
type T
    as long   f
    as string s
    as wstring * 8 w
    as long   b : 4
end type
enum EN : e1 = 1 : e5 = 5 : e9 = 9 : end enum
namespace NS : dim shared as long nk : end namespace

dim shared as long k, arr( 0 to 1 )
dim shared as double d
dim shared as boolean bo
dim shared as EN en_
dim shared as long ptr p, own
dim shared as string sx, sarr( 0 to 1 )
dim shared as zstring * 8 sz
dim shared as wstring * 8 sw
dim shared as string * 4 sf
dim shared as T tt

sub Fill( byval n as long, byref s as string )
    k = n : d = n : bo = (n = 5) : en_ = n : arr( 1 ) = n : NS.nk = n : tt.f = n : tt.b = n
    if own then *own = n
    p = iif( n = 5, @arr( 0 ), @arr( 1 ) )
    sx = s : sarr( 1 ) = s : sz = s : sw = wstr( s ) : sf = s : tt.s = s : tt.w = wstr( s )
end sub
function G( byval n as long ) as long
    Fill( 5, "five" )
    return n
end function
function TextG( byval n as long ) as string
    Fill( 5, "five" )
    return chr( n )
end function
function F( byval n as long ) as long
    print n;
    return n
end function
function TextF( byval n as long ) as string
    print " "; chr( n );
    return chr( n )
end function

#macro SEL( lbl, subj, nine, five, one )
    Fill( 1, "1111" )
    select case subj
    case nine : print lbl; " nine"
    case five : print lbl; " new"
    case one  : print lbl; " old"
    case else : print lbl; " else"
    end select
#endmacro
#define NUM( lbl, subj ) SEL( lbl, subj, G( 9 ), 5, 1 )
#define TXT( lbl, subj ) SEL( lbl, subj, TextG( 57 ), "five", "1111" )

sub Params( byval v as long, byref r as long, byref rs as string )
    own = @v
    NUM( "byval", v )
    own = 0
    NUM( "byref", r )
    TXT( "byref string", rs )
end sub

sub Locals( )
    dim as long l
    dim byref as long br = k
    static as long st
    own = @l
    NUM( "local", l )
    own = @st
    NUM( "static", st )
    own = 0
    NUM( "byref var", br )
end sub

NUM( "shared", k )
NUM( "parentheses", ((k)) )
NUM( "double", d )
SEL( "enum", en_, cast( EN, G( 9 ) ), e5, e1 )
SEL( "boolean", bo, (G( 0 ) = 1), true, false )
SEL( "pointer", p, iif( G( 0 ), @k, @k ), @arr( 0 ), @arr( 1 ) )
NUM( "namespace", NS.nk )
NUM( "same type", clng( k ) )
NUM( "other type", culng( k ) )
NUM( "*@", *@k )
NUM( "type<long>", type<long>( k ) )
NUM( "sum", k + 0 )
NUM( "element", arr( 1 ) )
NUM( "deref", *p )
NUM( "field", tt.f )
NUM( "bitfield", tt.b )
TXT( "string", sx )
TXT( "str( string )", str( sx ) )
TXT( "zstring", sz )
TXT( "wstring", sw )
TXT( "string * 4", sf )
TXT( "string element", sarr( 1 ) )
TXT( "string field", tt.s )
TXT( "wstring field", tt.w )
TXT( "string chain", sx & "" )
Params( 1, k, sx )
Locals( )

Fill( 1, "1111" )
select case k
case G( 9 ) to 12 : print "range nine"
case 4 to 6 : print "range new"
case 0 to 2 : print "range old"
end select
Fill( 1, "1111" )
select case k
case is > G( 4 ) : print "is new"
case else : print "is old"
end select
Fill( 1, "1111" )
select case k
case 9, G( 9 ), 5 : print "list new"
case 1 : print "list old"
end select
Fill( 1, "1111" )
select case k
case 1 to G( 2 ) : print "range end old"
case else : print "range end new"
end select

'' the values worked out
select case k
case F( 9 ) to F( 10 ) : print " in"
case F( 7 ) to F( 8 ), F( 1 ) to F( 2 ), F( 5 ) : print " third"
end select
select case k + 0
case F( 1 ) to F( 10 ) : print " in"
end select
select case "m"
case TextF( 120 ) to TextF( 122 ) : print " in"
case TextF( 97 ) to TextF( 122 ) : print " second"
end select
'' a wide value never reached had its buffer deleted
sw = wstr( "m" )
select case sw
case TextF( 109 ), TextF( 98 ) : print " first"
end select
select case sw
case TextF( 120 ) to TextF( 122 ) : print " in"
case else : print " else"
end select
