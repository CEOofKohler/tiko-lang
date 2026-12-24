' an integer inside a floating constant expression has its own type's value
const as ulong M = -1
print "ulong "; M / 2
const as ubyte K = 300
print "ubyte "; K / 2
const as byte B = 200
print "byte "; B / 2
const as ulongint Top = -1
print "ulongint "; Top / 18446744073709551616.0
const as long N = -3
print "long "; N / 2

' and arithmetic between two of them is an integer's
print "exact "; (9007199254740993 - 9007199254740992) / 2
print "divided "; (7 \ 2) * 1.5
print "wider "; (M + 1) * 0.5

' in every place that reads such a value
const as double HalfM = M / 2
print "const "; HalfM
dim shared as double whole = M / 2
print "shared "; whole
const Rounded = cint( M / 2 )
print "cint "; Rounded
const as string Text = str( M / 2 )
print "str "; Text
dim as double x = 1, fromData
print "chain "; x * M * 2.0
read fromData
print "data "; fromData
data M / 2
