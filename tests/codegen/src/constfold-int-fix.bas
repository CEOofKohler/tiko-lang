' int( ) and fix( ) of an integer constant are that integer, at any size
const Top = int( 9223372036854775807 )
print "Top "; Top
const Past53 = fix( 9007199254740993 )
print "Past53 "; Past53
const Bottom = fix( -9223372036854775807 )
print "Bottom "; Bottom
const Unsigned_ = int( 18446744073709551615ull ) \ 2
print "Unsigned "; Unsigned_
const Wide = int( 18446744073709551616 ) - 1
print "Wide "; Wide

' a float is still floored, or cut
const Floored = int( -2.5 )
print "Floored "; Floored
const Cut = fix( -2.5 )
print "Cut "; Cut
const Halved = int( 7 / 2 )
print "Halved "; Halved
