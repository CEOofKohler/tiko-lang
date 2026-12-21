'' tests/diagnostics/field-list-needs-braces.test: an array field, or a row of one, without its own
'' '{ ... }' in a field list -- TKO1416, fbc 1.10.1's error 64 for each line alone.
type G2
    as int32 g( 0 to 1, 0 to 1 )
    as int32 z
end type
type G3
    as int32 h( 0 to 1, 0 to 1, 0 to 1 )
    as int32 z
end type
type ONE
    as int32 a( 0 to 1 )
end type
type TWO
    as int32 a( 0 to 1 )
    as int32 z
end type
type DONE extends ONE
    declare constructor( )
end type
constructor DONE( )
    base( ( ( 1, 2 ) ) )
end constructor
type WG
    as G2 w = ( { 1, 2 }, 5 )
end type

dim as G2 x1 = ( { 1, 2 }, 5 )
dim as G2 x2 = type<G2>( { { 1, 2 }, 3 }, 5 )
dim as G2 ptr x3 = new G2( { 1, { 3, 4 } }, 5 )
dim as G3 x4 = ( { { 1, 2 }, { 3, 4 } }, 5 )
dim as G3 x5 = ( { { { 1, 2 } }, { 3, 4 } }, 5 )
dim as ONE o1 = type<ONE>( ( ( 1, 2 ) ) )
dim as ONE o2 = type<ONE>( ( { 1, 2 } ) )
dim as ONE o3 = ( ( ( 1, 2 ) ) )
dim as TWO o4 = type<TWO>( ( ( 1, 2 ) ), 5 )
