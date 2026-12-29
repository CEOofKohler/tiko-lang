'' A BOOLEAN CONSTANT COMPUTED WHILE COMPILING IS -1 WHEN IT IS TRUE, in every constant made from
'' it. K has no type written: its value came from the table of computed values as the byte the
'' program stores, 1, so 'cint( K )' was 1, 'K = true' false and 'not K' -2. KB is the same with
'' its type written, B an ordinary true constant; the last column of the first two lines is the
'' conversion made by the program.

function IsOdd( byval n as integer ) as boolean
    return (n and 1) = 1
end function

const K = IsOdd( 3 )
const Z = IsOdd( 4 )
const KB as boolean = IsOdd( 3 )
const B = (3 > 2)

const N = cint( K )
const NZ = cint( Z )
const NKB = cint( KB )
const NB = cint( B )
const NSAME = cint( K = true )
const NDIFF = cint( Z = true )
const NNOT = cint( not K )
const NNOTZ = cint( not Z )

print "true"; NB; N; NKB; cint( IsOdd( 3 ) )
print "false"; NZ; cint( IsOdd( 4 ) )
print "same"; NSAME; NDIFF
print "not"; NNOT; NNOTZ
