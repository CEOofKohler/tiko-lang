' '^' is a floating operator, in an integer constant too
const as integer Eighths = (2 ^ -1) * 8
print "Eighths "; Eighths
dim shared as integer tenths = (10 ^ -1) * 100
print "tenths "; tenths

' a result past a LONG is converted as a float is, and does not wrap
const Called = clng( 2 ^ 32 )
print "Called "; Called
const Casted = cast( long, (2 ^ 32) + 1 )
print "Casted "; Casted

' the positions the compiler reads a value in
const as longint Large = 2 ^ 60
print "Large "; Large
enum Powers
    Shifted = 2 ^ 60
    Half = (2 ^ -1) * 8
    AfterHalf
    Named = Large
end enum
print "enum "; clngint( Shifted ); clngint( Half ); clngint( AfterHalf ); clngint( Named )
dim as ubyte room(0 to Eighths)
print "room "; ubound( room )
dim shared as longint list(0 to 2) = { 2 ^ 60, (2 ^ -1) * 8, 2 ^ 3 }
print "list "; list(0); list(1); list(2)
dim shared as ulongint high = 2 ^ 63
print "high "; high
dim shared as boolean flag = 2 ^ -1
print "flag "; flag

' an exact integer is still one
const Kilo = 2 ^ 10 \ 3
print "Kilo "; Kilo
const Cubed = cint( (-2) ^ 3 )
print "Cubed "; Cubed
const as ulongint Below = 2 ^ 53
print "Below "; Below
