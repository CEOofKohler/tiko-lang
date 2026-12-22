type P1 : as long a, b : end type
type Q1 : as long z : end type
dim as P1 p
dim as Q1 q
dim as long v
print cptr( P1, v ).a
print cptr( P1, @p ).a
print cptr( P1, q ).a
print cptr( P1, p ).a
