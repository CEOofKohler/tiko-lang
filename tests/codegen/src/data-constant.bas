'' DATA with constants, read into a string, a number and a boolean.
const K = 5, T1 = true, S1 = "hi"
const as single F1 = 0.1
const as double D1 = 1.5
const as long L1 = 2.5
const as ulong W1 = &hffffffff
enum E : a1 = 3 : a2 : end enum
namespace N : const Q = 7 : end namespace
dim as string s
restore words
for i as long = 1 to 25 : read s : print s; "|"; : next
print
restore bools
dim as boolean b
for i as long = 1 to 6 : read b : print b; *cptr( ubyte ptr, @b ); " "; : next
print
restore bools
dim as long l : dim as double d : dim as ubyte u : dim as zstring * 6 z
read l, d, u, l, z : print l; d; u; " "; z
restore words
read l, d, u : print l; d; u
words:
data K, K + 1, (-K), K * 2.5, K / 2, T1, not T1, S1, S1 + "!", F1, F1 * 2, D1, -D1, D1 + 1, L1, L1 + 0.25, W1
data a1, E.a2, a1 or a2, N.Q, sizeof( long ), culng( -1 ), 1 = 1, true andalso false
bools:
data true, -1, false, 0, T1, 5
