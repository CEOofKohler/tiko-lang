'' A FLOATING-POINT CONSTANT COMPUTED WHILE COMPILING, WHERE A CONSTANT IS REQUIRED: an enum member's
'' value and a field's array bound. The unit is compiled again with the values, as it is for an
'' integer one (mir/ctfe-late-run), and on that pass the floating folder has to find KF and KS in
'' the table: it did not, so e1 was 0, e2 1 and the field a dynamic array, all without a word.
'' K is an integer one inside a floating expression. The 'same' line is the program's own answer.

function Half( byval d as double ) as double
    return d / 2
end function
function Sq( byval k as integer ) as integer
    return k * k
end function

const KF = Half( 9 )
const KS as single = Half( 5 )
const K = Sq( 3 )

enum E
    e1 = cint( KF * 2 )
    e2
    e3 = cint( KS * 10 )
    e4 = cint( K * 1.5 )
end enum
type T
    as long a( cint( KF ) )
end type

dim as T t
print "enum"; e1; e2; e3; e4
print "same"; cint( Half( 9 ) * 2 ); cint( Half( 5 ) * 10 ); cint( Sq( 3 ) * 1.5 )
print "bound"; ubound( t.a ); cint( Half( 9 ) )
