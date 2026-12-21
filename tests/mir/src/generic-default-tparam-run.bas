'' Parameter defaults of generic procedures that name a type parameter. See
'' tests/mir/generic-default-tparam-run.test.
function Z( of T )( byval a as T, byval n as int32 = sizeof( T ) ) as string
    return str( n )
end function
declare function ZD( of T )( byval a as T, byval n as int32 = sizeof( T ) ) as string
function ZD( of T )( byval a as T, byval n as int32 ) as string
    return str( n )
end function
function P2( of K, V )( byval kk as K, byval vv as V, byval n as int32 = sizeof( K ) + sizeof( V ) ) as string
    return str( n )
end function
function C2( of T )( byval a as T, byval b as T = cast( T, 2.75 ) ) as string
    return str( b )
end function
type Box( of T )
    as T v
    declare function Sz( byval n as int32 = sizeof( T ) ) as int32
end type
function Box( of T ).Sz( byval n as int32 ) as int32
    return n
end function
dim as Box( of int16 ) bx
print Z( 1ll ); Z( cast( int16, 1 ) ); Z( 1ll, 9 ); " "; Z( of int64 )( 1 ); Z( of int16 )( 1 )
print ZD( 1ll ); ZD( 1.5 ); ZD( cast( int8, 1 ), 4 )
print P2( 1ll, 1.5 ); " "; P2( cast( int16, 1 ), cast( int8, 1 ) ); " "; C2( 1ll ); " "; C2( 1.0 ); " "; bx.Sz( )
