type Bx( of T )
    as T v
    declare function Get( ) as T
end type
function Peek_( of T )( byref b as Bx( of T ) ) as T
    return b.v
end function
function Bx( of T ).Get( ) as T
    return Peek_( this )
end function
dim as Bx( of int32 ) b
b.v = 7
print b.Get( )
