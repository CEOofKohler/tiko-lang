type P1 : as long ptr q : end type
enum E1 : aa : bb : end enum
dim as long v = 7
dim as ubyte ub = 7
dim as boolean bo = true
dim as integer i = 7
dim as string s = "abc"
dim as E1 en = bb
dim as long ptr p
dim as any ptr ap
dim as P1 u
const as long kl = 5
const as boolean kf = false
poke long ptr, @p, v
p = v
ap = ub
u.q = bo
p = clng( 5 )
p = kl
p = true
p = asc( s )
dim as long ptr p2 = v
poke long ptr, @p, i
p = i
p = v + 1
p = en
p = 5
p = asc( "a" )
p = 0
p = clng( 0 )
p = false
p = kf
poke long ptr, @p, 0
