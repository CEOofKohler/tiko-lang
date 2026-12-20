type Box( of T )
    as T v
end type
type Inner
    as int32 a
end type
type G
    as int32 n = 7
    declare function Show( byref x as const float64 ) as string
    declare function Show( of U )( byref x as const U ) as string
    declare function Show( of U )( byval p as U ptr ) as int64
    declare function Show( of U )( byref b as Box( of U ) ) as string
    declare static function Sz( of U )( byref x as const U ) as int32
    declare static function Sz( of U )( byref b as Box( of U ) ) as int32
end type
function G.Show( byref x as const float64 ) as string
    return "float64"
end function
function G.Show( of U )( byref x as const U ) as string
    return "U" & str( sizeof( U ) ) & "/" & str( this.n )
end function
function G.Show( of U )( byval p as U ptr ) as int64
    return 1000 + sizeof( U ) + this.n
end function
function G.Show( of U )( byref b as Box( of U ) ) as string
    return "Box[" & this.Show( b.v ) & "," & str( this.Show( @b.v ) ) & "]"
end function
function G.Sz( of U )( byref x as const U ) as int32
    return sizeof( U )
end function
function G.Sz( of U )( byref b as Box( of U ) ) as int32
    return 100 + G.Sz( b.v )
end function
dim as G gg
dim as Inner i
dim as Box( of Inner ) b
dim as int64 l
dim as Box( of int64 ) bl
dim as float64 d
print gg.Show( i ); " | "; gg.Show( b ); " | "; str( gg.Show( @i ) )
print gg.Show( bl ); " | "; str( gg.Show( @l ) ); " | "; gg.Show( l )
print gg.Show( d )
print str( G.Sz( i ) ); " | "; str( G.Sz( b ) ); " | "; str( G.Sz( bl ) ); " | "; str( G.Sz( l ) )
