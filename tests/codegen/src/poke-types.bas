type P1 : x as long : y as long : end type
type C1
 s as string
 declare operator let( byref r as C1 )
end type
operator C1.let( byref r as C1 ) : print "let" : s = r.s : end operator
type fp as function( as long ) as long
function ff( a as long ) as long : return a * 2 : end function
dim as long v = 42, w = 9
dim as long ptr p = @v
poke long ptr, @p, @w
print *p
dim as P1 u, u2
dim as P1 ptr up = @u
poke P1 ptr, @up, 0
print up = 0
u2.x = 11 : u2.y = 12
poke P1, @u, u2
print u.x, u.y
peek( long ptr, @p ) = @v
print *p
dim as C1 c, d : d.s = "dd"
poke C1, @c, d
print c.s
dim as string s = "abc"
poke string, @s, "xyz" : print s
poke string, @s, s & "1" : print s
dim as zstring * 6 z
poke zstring, @z, "hey" : print z
poke zstring * 6, @z, "heythere" : print z
poke any ptr, @p, @w : print *p
dim as fp f
poke fp, @f, @ff : print f( 4 )
poke typeof( p ), @p, @v : print *p
poke const long, @v, 4 : print v
peek( P1, @u ) = type<P1>( 3, 4 ) : print u.y
poke P1, @u, type<P1>( 5, 6 ) : print u.y
