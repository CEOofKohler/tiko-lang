'' Forward-declared generic operators, defaults written only in a generic's declaration, and generic
'' sets that differ only by an array parameter. See tests/mir/generic-forward-gaps-run.test.
type Box( of T )
    as T v
end type
type Pair( of T )
    as T a, b
end type
declare operator +( of T )( byref a as Box( of T ), byref b as Box( of T ) ) as T
declare operator +( of T )( byref a as Pair( of T ), byref b as Pair( of T ) ) as T
operator +( of T )( byref a as Box( of T ), byref b as Box( of T ) ) as T
    return a.v + b.v
end operator
operator +( of T )( byref a as Pair( of T ), byref b as Pair( of T ) ) as T
    return a.a + b.b
end operator

type Holder
    declare function S( of T )( byval a as T, byval n as int32 = 3 ) as string
    as int32 k
end type
function Holder.S( of T )( byval a as T, byval n as int32 ) as string
    return str( n )
end function
declare function D( of T )( byval a as T, byval n as int32 = 3 ) as string
function D( of T )( byval a as T, byval n as int32 ) as string
    return str( n )
end function
'' The declaration's default wins over the body's, as for an ordinary procedure (fbc: warning 36).
declare function W( of T )( byval a as T, byval n as int32 = 3 ) as string
function W( of T )( byval a as T, byval n as int32 = 5 ) as string
    return str( n )
end function

function Shape( of T )( byref v as T ) as string
    return "one"
end function
function Shape( of T )( v( any ) as T ) as string
    return "array" & str( ubound( v ) )
end function
sub Pass( q( ) as double )
    print Shape( q( ) ); " "; Shape( q( 1 ) )
end sub
function K( of T )( byref v as T ) as string
    return "gen"
end function
function K( of T )( byval v as T ptr ) as string
    return "genptr"
end function
function K( v( ) as int32 ) as string
    return "ordarray"
end function

declare function F( of T as Integral )( byval v as T ) as string
declare function F( of T as Floating )( byval v as T ) as string
declare function G( of T )( byref v as T ) as string
declare function G( of T )( v( any ) as T ) as string

dim as Box( of int32 ) x1, x2
dim as Box( of double ) d1, d2
dim as Pair( of int64 ) p1, p2
x1.v = 1 : x2.v = 2 : d1.v = 0.5 : d2.v = 0.25 : p1.a = 10 : p2.b = 20
print x1 + x2; d1 + d2; p1 + p2
dim as Holder hv
print hv.S( 1ll ); hv.S( 1ll, 6 ); " "; D( 1ll ); D( 1.5, 4 ); " "; W( 1ll ); W( 2.5 )
dim as int32 x, fx( 3 )
dim as string ws( ) : redim ws( 5 )
dim as double dd( 2 )
print Shape( x ); " "; Shape( fx( ) ); " "; Shape( ws( ) ); " "; Shape( fx( 2 ) ); " "; Shape( 7 )
Pass( dd( ) )
print K( x ); " "; K( @x ); " "; K( fx( ) )
dim as int32 arr( 1 )
print F( 1ll ); F( 1.5 ); " "; G( 3 ); G( arr( ) )

function F( of T as Integral )( byval v as T ) as string
    return "i"
end function
function F( of T as Floating )( byval v as T ) as string
    return "f"
end function
function G( of T )( byref v as T ) as string
    return "v"
end function
function G( of T )( v( any ) as T ) as string
    return "a"
end function
