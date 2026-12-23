type T
    a as long
end type
operator len( byref x as T ) as integer
    return 77
end operator
dim shared v as long
dim shared o as T
dim shared s as string
dim shared u as ustring
dim shared a( ) as long
dim shared x1 as integer = iif( sizeof( v ) = 4, v, 5 )
dim shared x2 as integer = iif( v, 4, 5 )
dim shared x3 as integer = len( s )
dim shared x4 as integer = len( u )
dim shared x5 as integer = len( o )
dim shared x6 as integer = ubound( a )
dim shared x7 as integer = len( v ) + v
const K1 = len( s )
const K2 = sizeof( v ) + v
enum
    E1 = len( o )
end enum
sub q( p( ) as long )
    static y as integer = ubound( p )
end sub
dim f1 as string * sizeof( Zork )
dim f2 as string * len( s )
'' fbc accepts this one: 4. An enum's values are folded before 'sgn' has its type.
enum
    E2 = sizeof( sgn( v ) )
end enum
