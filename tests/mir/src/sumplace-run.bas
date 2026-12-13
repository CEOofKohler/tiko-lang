'' HIGH-0.2.1 H3: a sum's payloads built in place, Defaultable, target typing (sumplace-run.test).
dim shared as int32 made, gone

type NDC                                    '' no default constructor
    as int32 a
    declare constructor( byval n as int32 )
    declare constructor( byref r as const NDC )
    declare destructor( )
end type
constructor NDC( byval n as int32 ) : a = n : made += 1 : end constructor
constructor NDC( byref r as const NDC ) : a = r.a : made += 1 : end constructor
destructor NDC( ) : gone += 1 : end destructor

type Dflt
    as int32 v = 7
end type

'' A payload of NDC in any variant but the first: built from its source, never from nothing.
enum Held
    Empty
    Got( n as NDC, s as ustring )
end enum

'' A sum whose name starts with 'q' (its payload type began like a placeholder).
enum Quad
    Nothing
    Sq( side as int32 )
end enum

enum Opt( of T )
    None_
    Some_( v as T )
end enum

function Has( of T )( byref o as Opt( of T ) ) as boolean
    match o
    case Some_( x ) : return true
    case else       : return false
    end match
end function

sub Take( byval o as Opt( of int32 ) )
    print "take "; Has( o )
end sub

type Rec
    as Opt( of int32 ) opt
end type

function Make( of T )( ) as ustring
    when T is Defaultable
        dim as T x
        return "default"
    else
        return "none"
    end when
end function

scope
    dim as Held h = Got( NDC( 5 ), "hi" )
    dim as Held g = h
    match g
    case Got( n, s ) : print "got"; n.a; " "; s
    case Empty       : print "empty"
    end match
    g = Empty
    match g
    case Empty : print "g empty"
    case else  : print "g ?"
    end match
    dim as Held d
    match d
    case Empty : print "default empty"
    case else  : print "?"
    end match
end scope
print "live"; made - gone

dim as Quad q = Sq( 4 )
match q
case Sq( s ) : print "sq"; s
case else    : print "nothing"
end match

'' 'new( p ) T( x )' of a T with no copy constructor of its own: the implicit copy.
type Pair
    as int32 x
    declare constructor( byval n as int32 )
end type
constructor Pair( byval n as int32 ) : x = n : end constructor
dim as Pair src = Pair( 9 )
dim as Pair dst = Pair( 0 )
var pp = new( @dst ) Pair( src )
print "placed"; dst.x

'' Target typing: an assignment's right side, an argument to a single callee.
dim as Opt( of int32 ) o = Some_( 3L )
o = None_
print "o "; Has( o )
o = Some_( 7 )
print "o "; Has( o )
dim as Rec r
r.opt = Some_( 2 )
print "r "; Has( r.opt )
dim as Opt( of int32 ) arr( 0 to 1 )
arr( 1 ) = Some_( 1 )
arr( 1 ) = None_
print "arr "; Has( arr( 1 ) )
Take( None_ )
Take( Some_( 5 ) )

print Make( of int32 )( ); " "; Make( of Dflt )( ); " "; Make( of NDC )( )
