' a constant's declared type counts by any name: a sized name, a typedef, 'integer<N>'
type Small as ubyte
type Handle as ulong
const as uint8 K = 300
const KNext = K + 1
print "K "; K
print "KNext "; KNext
const as uint64 AllBits = &hFFFFFFFFFFFFFFFF
const HalfBits = AllBits \ 2
print "HalfBits "; HalfBits
const as uint32 M = -1
const MNext = M + 1
print "MNext "; MNext
print "M \ 2 "; M \ 2
const as int16 S16 = 40000
const STwice = S16 * 2
print "STwice "; STwice
const as Small Q = 300
const QTwice = Q * 2
print "QTwice "; QTwice
const as Handle NoHandle = -1
const HNext = NoHandle + 1
print "HNext "; HNext
const Eight = 8
const as uinteger<Eight> Sized = 300
const SizedNext = Sized + 1
print "SizedNext "; SizedNext

' the keyword spelling, an enum value and an array bound
const as ubyte KKey = 300
const KKeyNext = KKey + 1
print "KKeyNext "; KKeyNext
enum Level
    Low = K + 1
    High
end enum
print "Low "; cint( Low ); cint( High )
dim as byte arr( 0 to K )
print "arr "; ubound( arr )
