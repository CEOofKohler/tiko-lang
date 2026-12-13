function Sq( byval n as long ) as long
    return n * n
end function
dim shared g as long = 3
enum E
    X = Sq( 2 )
    Y = g
    Z = sizeof( long )
end enum
dim s as string * Sq( 2 )
dim z as zstring * g
type U
    f as string * Sq( 2 )
end type
#assert Sq( 2 ) = 4
#assert g = 3
#assert sizeof( long ) = 4
