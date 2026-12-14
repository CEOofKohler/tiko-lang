'' H5 STAGE 4: COMPILE-TIME VALUES IN THE POSITIONS RESOLVE READS -- the N of 'string * N', an enum
'' value, '#assert', a field's array bound -- from constants computed while compiling, from a
'' constant naming one, from a string constant's length, and from a call written in the position
'' itself. The unit is compiled again with the values (ctfe/ctfecarry.tiko). Every line marked
'' '' 11 is fbc's error 11; with the values written as literals fbc prints what this prints
'' (probed 2026-12-13). G needs a third pass: it reads the size of a type that K sizes.

function Sq( byval k as integer ) as integer
    return k * k
end function
function Nm( byval k as integer ) as string
    return "n" & k
end function
const K = Sq( 3 )                       '' 11
const C1 = Nm( 12 )                     '' 11
const K2 = K + 1
type T
    as zstring * K z
    as integer a( K )
    as zstring * len( C1 ) + 1 y
    as zstring * Sq( 2 ) w              '' 11
end type
function Grow( ) as integer
    return sizeof( T ) + 1
end function
const G = Grow( )                       '' 11
type V
    as byte b( 1 to G )
end type
enum E
    e1 = K2
    e2
    e3 = Sq( 5 )                        '' 11
end enum
#assert K = 9
#assert Sq( 2 ) = 4                     '' 11
dim shared ga( K ) as integer
dim shared zz as zstring * Sq( 3 )      '' 11
sub Show( )
    dim as zstring * K2 lz = "abcdefghijklmn"
    print "local"; sizeof( lz ); " "; lz
end sub
dim as T t
print "type"; sizeof( T ); ubound( t.a ); sizeof( t.z ); sizeof( t.y ); sizeof( t.w )
print "enum"; e1; e2; e3; Sq( 3 ) + 1; Sq( 5 )
print "shared"; ubound( ga ); sizeof( zz )
print "chain"; G; Grow( ); sizeof( V )
Show( )
