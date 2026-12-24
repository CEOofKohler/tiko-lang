' an unsigned 32-bit constant keeps its number where 64 bits are wanted
const as integer White = rgb( 255, 255, 255 )
print "White "; White
const as uinteger Black = rgb( 0, 0, 0 )
print "Black "; Black
const as longint AllOnes = &hFFFFFFFFul
print "AllOnes "; AllOnes
const RedInt = cint( rgb( 255, 0, 0 ) )
print "RedInt "; RedInt
const RedUns = culngint( rgb( 255, 0, 0 ) )
print "RedUns "; RedUns
const SizeOfIt = abs( &hFFFFFFFFul )
print "SizeOfIt "; SizeOfIt
const SignOfIt = sgn( &hFFFFFFFFul )
print "SignOfIt "; SignOfIt
const Negated = -&hFFFFFFFFul
print "Negated "; Negated
const Flipped = not &hFFFFFFFFul
print "Flipped "; Flipped
const AsText = str( &hFFFFFFFFul )
print "AsText "; AsText
const AsText64 = str( &hFFFFFFFFFFFFFFFFull )
print "AsText64 "; AsText64
const Picked = iif( White <> 0, &hFFFFFFFFul, 5ll )
print "Picked "; Picked
enum Colours
    Red = rgb( 255, 0, 0 )
    AfterRed
end enum
print "Red "; cint( Red ); cint( AfterRed )
dim as integer v = 4294901760
select case v
case rgb( 255, 0, 0 ) : print "plain red"
case else             : print "plain other"
end select
select case as const v
case rgb( 255, 0, 0 ) : print "const red"
case else             : print "const other"
end select

' a negation is signed, whatever it negates
const Lowest = -2147483648 \ 2
print "Lowest "; Lowest
const IsNegative = -2147483648 < 0
print "IsNegative "; IsNegative
const LowestText = str( -2147483648 )
print "LowestText "; LowestText

' at 32 bits nothing changed
const as long Same = &hFFFFFFFFul
print "Same "; Same
const as ulong Kept = &hFFFFFFFFul
print "Kept "; Kept
dim as long asLong = rgb( 255, 255, 255 )
print "asLong "; asLong
' -1 is not 4294967295, as a variable of the constant's type has it too
select case asLong
case rgb( 255, 255, 255 ) : print "long white"
case else                 : print "long other"
end select
