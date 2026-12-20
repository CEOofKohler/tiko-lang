type myint as int32
type Box( of T )
    as T v
end type
type Bag( of T )
    as T v
end type
declare function F( of T as Integral )( byval a as T ) as string
declare function F( of T as Floating )( byval a as T ) as string
declare function R( of T as Integral )( byval a as T ) as string
declare function R( of T as Floating )( byval a as T ) as string
declare function P( of T )( byref a as T ) as string
declare function P( of T )( byval a as T ptr ) as string
declare function K( of T )( byval a as T ) as string
declare function K( of T, U )( byval a as T ) as string
declare function A( of T as Integral )( byval a as T, byval n as int32 ) as string
declare function A( of T as Floating )( byval a as T, byval n as int32 ) as string
declare function H overload( byval a as string ) as string
declare function H( of T as Integral )( byval a as T ) as string
declare function H( of T as Floating )( byval a as T ) as string
declare function One( of T as Integral )( byval a as T ) as string
declare function Two( of T )( byref a as T ) as string
declare function Gt( of T )( byref a as Box( of T ) ) as string
declare function Ls( of T )( byval a as T, byval n as int32 ) as string
declare function Ls2( of T as Integral )( byval a as T ) as string
namespace N
    declare function F( of T as Integral )( byval a as T ) as string
    declare function F( of T as Floating )( byval a as T ) as string
end namespace
dim shared as int64 l
dim shared as Box( of int32 ) bx
dim shared as Bag( of int32 ) bg
sub Show( )
    print F( l ); " "; F( 2.5 ); " | "; R( l ); " "; R( 2.5 )
    print P( l ); " "; P( @l ); " | "; K( of int64 )( l ); " "; K( of int64, int16 )( l )
    print A( l, 1 ); " "; A( 2.5, 2 ); " | "; H( l ); " "; H( 2.5 ); " "; H( "x" )
    print One( l ); " "; One( 2.5 ); " | "; Two( l ); " "; Two( @l ); " | "; Gt( bx ); " "; Gt( bg )
    print Ls( l, 1 ); " "; Ls2( l ); " | "; N.F( l ); " "; N.F( 2.5 )
end sub
'' before the definitions
print F( l ); " "; F( 2.5 ); " | "; R( l ); " "; R( 2.5 ); " | "; N.F( l ); " "; N.F( 2.5 )
'' in the declarations' order
function F( of T as Integral )( byval a as T ) as string
    return "integral" & str( sizeof( T ) )
end function
function F( of T as Floating )( byval a as T ) as string
    return "floating" & str( sizeof( T ) )
end function
'' in the other order, under other names
function R( of U as Floating )( byval a as U ) as string
    return "floating" & str( sizeof( U ) )
end function
function R( of V as Integral )( byval a as V ) as string
    return "integral" & str( sizeof( V ) )
end function
'' by parameter shape, and by the number of type parameters
function P( of U )( byval a as U ptr ) as string
    return "Tptr"
end function
function P( of U )( byref a as U ) as string
    return "T"
end function
function K( of X, Y )( byval a as X ) as string
    return "two" & str( sizeof( Y ) )
end function
function K( of X )( byval a as X ) as string
    return "one"
end function
'' other names and an alias, which fit neither declaration as written
function A( of U as Floating )( byval a as U, byval n as myint ) as string
    return "floating" & str( n )
end function
function A( of U as Integral )( byval a as U, byval n as myint ) as string
    return "integral" & str( n )
end function
'' beside an ordinary overload
function H( of T as Floating )( byval a as T ) as string
    return "floating"
end function
function H( byval a as string ) as string
    return "string"
end function
function H( of T as Integral )( byval a as T ) as string
    return "integral"
end function
'' ONE is declared, and the first definition is the other member's
function One( of T as Floating )( byval a as T ) as string
    return "floating"
end function
function One( of T as Integral )( byval a as T ) as string
    return "integral"
end function
function Two( of T )( byval a as T ptr ) as string
    return "Tptr"
end function
function Two( of T )( byref a as T ) as string
    return "T"
end function
function Gt( of T )( byref a as Bag( of T ) ) as string
    return "bag"
end function
function Gt( of T )( byref a as Box( of T ) ) as string
    return "box"
end function
'' a lone declaration is joined as loosely as before: an alias, a constraint left out
function Ls( of U )( byval a as U, byval n as myint ) as string
    return "alias"
end function
function Ls2( of T )( byval a as T ) as string
    return "bare"
end function
namespace N
    function F( of T as Floating )( byval a as T ) as string
        return "Nfloating"
    end function
    function F( of T as Integral )( byval a as T ) as string
        return "Nintegral"
    end function
end namespace
Show( )
