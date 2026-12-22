type P1 : x as long : y as long : end type
dim as long v, a32
dim as long ptr p
dim as P1 u
dim as string s
print peek( any, @v )
poke any, @v, 1
poke long ptr, @p, "abc"
poke long ptr, @p, 5.5
poke long ptr, "a", @v
poke P1, @u, 5
poke string, @s, 5
print peek( long ptr, a32 ) = 0
print peek( nosuch ptr, @v ) = 0
print peek( long ptr )
