' a cast to a 64-bit integer type gives a constant that type's sign
const HalfOfAll = cast( uinteger, -1 ) \ 2
print "HalfOfAll "; HalfOfAll
const Shifted = cast( uinteger, -1 ) shr 1
print "Shifted "; Shifted
const Positive = cast( ulongint, -1 ) > 0
print "Positive "; Positive
const SignedHalf = cast( longint, 18446744073709551615ull ) \ 2
print "SignedHalf "; SignedHalf
const SignedLess = cast( integer, 18446744073709551615ull ) < 0
print "SignedLess "; SignedLess
const FromFloat = cast( ulongint, 1e19 )
print "FromFloat "; FromFloat
const FromUlong = cast( integer, &hFFFFFFFFul )
print "FromUlong "; FromUlong

' the other spelling of the same conversions
const ByName = cuint( -1 ) shr 1
print "ByName "; ByName
const FloatByName = culngint( 1e19 )
print "FloatByName "; FloatByName

' a float past a long is not wrapped, by either spelling; an integer is
const TooBig = cast( long, 1e10 )
print "TooBig "; TooBig
const TooBigByName = clng( 1e10 )
print "TooBigByName "; TooBigByName
const Wrapped = cast( long, &h80004005 )
print "Wrapped "; Wrapped
const Rounded = cast( longint, 2.5 ) + cast( long, 3.5 )
print "Rounded "; Rounded
