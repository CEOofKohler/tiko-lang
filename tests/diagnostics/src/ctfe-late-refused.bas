'' A CONSTANT COMPUTED WHILE COMPILING, used where Resolve needs a value before the computing runs
'' (H5 stage 4 will order them). Each use is TKO1386; before this check the N of 'zstring * K'
'' became 0, the field 'a( K )' a dynamic array and the enum member 0 -- all silently. fbc refuses
'' both constants as error 11.

function Sq( byval k as integer ) as integer
    return k * k
end function
function Nm( byval k as integer ) as string
    return "n" & k
end function
const K = Sq( 3 )
const C1 = Nm( 12 )
const K2 = K + 1
type T
    as zstring * K z                    '' TKO1386
    as integer a( K )                   '' TKO1386
    as zstring * len( C1 ) + 1 y        '' TKO1386: a string constant's length
end type
enum E
    e1 = K2                             '' TKO1386: through another constant
end enum
dim shared g( K ) as integer            '' fine: sized where the dim is, at run time
print sizeof( T ), e1, ubound( g ), K, C1
