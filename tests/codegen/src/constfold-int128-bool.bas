' a 128-bit constant is true when any of its bits is set
const as boolean Declared = 18446744073709551616
print "Declared "; Declared
const Converted = cbool( 18446744073709551616 )
print "Converted "; Converted
const Casted = cast( boolean, 18446744073709551616 )
print "Casted "; Casted
const Picked = iif( 18446744073709551616, 1, 2 )
print "Picked "; Picked
dim shared as boolean stored = 18446744073709551616
print "Stored "; stored

' one with no bit set is false, and one below 64 bits is as it was
const as boolean NoBits = cast( int128, 0 )
print "NoBits "; NoBits
const as boolean LowBit = cast( int128, 1 )
print "LowBit "; LowBit
const as boolean Plain = 5
print "Plain "; Plain
const as boolean Nought = 0
print "Nought "; Nought
