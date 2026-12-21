'' Unqualified calls to sibling methods DEFINED LATER in the file, inside a generic type's members:
'' sub and function siblings, two siblings calling each other, an overloaded sibling, a static and
'' a private one, from a constructor and an operator, over two instances each.

type Box( of T )
    v as T
    declare constructor( byval x as T )
    declare sub Show( )
    declare function Twice( ) as T
    declare sub Ping( byval n as integer )
    declare sub Pong( byval n as integer )
    declare sub Over( byval x as integer )
    declare sub Over( byval x as integer, byval y as integer )
    declare static function Make( byval x as T ) as integer
    declare operator += ( byval n as T )
end type

constructor Box( of T )( byval x as T )
    v = x
    Ping( 2 )
end constructor

operator Box( of T ).+= ( byval n as T )
    Over( 1, 2 )
    v = Twice( ) + n
end operator

sub Box( of T ).Show( )
    print "show"; Twice( ); Make( v )
    Over( 5 )
    Over( 6, 7 )
end sub

function Box( of T ).Twice( ) as T
    return v + v
end function

sub Box( of T ).Ping( byval n as integer )
    print "ping"; n
    if n > 0 then Pong( n - 1 )
end sub

sub Box( of T ).Pong( byval n as integer )
    print "pong"; n
    if n > 0 then Ping( n - 1 )
end sub

sub Box( of T ).Over( byval x as integer )
    print "over1"; x
end sub

sub Box( of T ).Over( byval x as integer, byval y as integer )
    print "over2"; x; y
end sub

static function Box( of T ).Make( byval x as T ) as integer
    return 7
end function

dim a as Box( of integer ) = Box( of integer )( 3 )
a.Show( )
a += 1
a.Show( )
dim b as Box( of double ) = Box( of double )( 1.5 )
b.Show( )
b += 1
b.Show( )

type Pair( of T )
    a as T
    b as T
    declare function Sum( ) as T
    declare function Both( ) as T
    declare sub Swap_( )
private:
    declare function Hid( ) as T
end type

function Pair( of T ).Both( ) as T
    Swap_( )
    return Sum( ) + Hid( )
end function

function Pair( of T ).Sum( ) as T
    return a + b
end function

sub Pair( of T ).Swap_( )
    dim t as T = a
    a = b
    b = t
    print "swap"; a; b
end sub

function Pair( of T ).Hid( ) as T
    return a
end function

dim p as Pair( of integer )
p.a = 1 : p.b = 2
dim rp as integer = p.Both( )
print "both"; rp
dim q as Pair( of single )
q.a = 0.5 : q.b = 4
dim rq as single = q.Both( )
print "both"; rq
