type U1
    as int32 x
end type
type U2
    as int32 y
end type
type P
    as int32 z
    private:
    declare sub Hid( )
end type
sub P.Hid( )
end sub
function Q( of T )( byval a as T ) as T
    dim as P pp
    pp.Hid( )
    dim as int32 n = "s"
    dim as T b = a
    b += 1
    return b
end function
type GB( of T )
    as T v
    declare sub Run( )
end type
sub GB( of T ).Run( )
    dim as P pp
    pp.Hid( )
    undeclaredThing = 3
end sub
dim as U1 u
dim as U2 w
print Q( 1 ), Q( 2.5 )
print Q( u ).x
print Q( w ).y
dim as GB( of int32 ) g1
dim as GB( of float64 ) g2
g1.Run( ) : g2.Run( )
