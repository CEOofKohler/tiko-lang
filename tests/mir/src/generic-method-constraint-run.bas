type myint as int32
type G
    as int32 n = 3
    declare function S( of T as Integral )( byval a as T ) as string
    declare function S( of T as Floating )( byval a as T ) as string
    declare function R( of T as Integral )( byval a as T ) as string
    declare function R( of T as Floating )( byval a as T ) as string
    declare function A( byval x as string ) as string
    declare function A( of T as Integral )( byval x as T, byval k as int32 ) as string
    declare function A( of T as Floating )( byval x as T, byval k as int32 ) as string
    declare function K( of T )( byval x as T ) as string
    declare function K( of T, U )( byval x as T ) as string
    declare static function Z( of T as Floating )( byval x as T ) as int32
    declare static function Z( of T as Integral )( byval x as T ) as int64
end type
'' in the declarations' order
function G.S( of T as Integral )( byval a as T ) as string
    return "integral" & str( sizeof( T ) ) & "/" & str( this.n )
end function
function G.S( of T as Floating )( byval a as T ) as string
    return "floating" & str( sizeof( T ) ) & "/" & str( this.n ) & "/" & this.S( 1 )
end function
'' in the other order, under other names
function G.R( of U as Floating )( byval a as U ) as string
    return "floating" & str( sizeof( U ) )
end function
function G.R( of V as Integral )( byval a as V ) as string
    return "integral" & str( sizeof( V ) )
end function
'' beside an ordinary overload, and a parameter written as an alias
function G.A( of T as Floating )( byval x as T, byval k as int32 ) as string
    return "floating" & str( k + this.n )
end function
function G.A( of T as Integral )( byval x as T, byval k as myint ) as string
    return "integral" & str( k + this.n )
end function
function G.A( byval x as string ) as string
    return "string"
end function
'' by the number of type parameters
function G.K( of T, U )( byval x as T ) as string
    return "two" & str( sizeof( U ) )
end function
function G.K( of T )( byval x as T ) as string
    return "one"
end function
'' static, with another result type
function G.Z( of T as Integral )( byval x as T ) as int64
    return 100 + sizeof( T )
end function
function G.Z( of T as Floating )( byval x as T ) as int32
    return 200 + sizeof( T )
end function
dim as G gg
dim as int64 l
dim as float32 f
print gg.S( l ); " | "; gg.S( 2.5 )
print gg.R( l ); " | "; gg.R( f )
print gg.A( l, 1 ); " | "; gg.A( f, 2 ); " | "; gg.A( "x" )
print gg.K( of int64 )( l ); " | "; gg.K( of int64, int16 )( l )
print str( G.Z( l ) ); " | "; str( G.Z( f ) )
