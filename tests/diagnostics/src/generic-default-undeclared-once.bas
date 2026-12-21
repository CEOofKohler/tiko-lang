function Q( of T )( byval a as T, byval n as int32 = nosuch ) as string
    return str( n )
end function

type GT( of T )
    v as T
    declare function M( byval n as int32 = nosuch2 ) as int32
end type
function GT( of T ).M( byval n as int32 = nosuch3 ) as int32
    return n
end function

print Q( 1ll ); Q( 1.5 ); Q( "x" )
dim as GT( of int32 ) a
dim as GT( of float64 ) b
print a.M( ); b.M( )
