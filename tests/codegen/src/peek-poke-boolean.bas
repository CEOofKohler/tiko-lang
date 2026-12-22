dim as byte b(0 to 3) = { 1, 0, 5, -1 }
print peek( boolean, @b(0) ); sizeof( peek( boolean, @b(0) ) )
print peek( boolean, @b(1) )
print peek( boolean, @b(2) )
poke boolean, @b(1), true
print b(1)
poke boolean, @b(1), 7
print b(1)
poke boolean, @b(1), 0
print b(1)
poke boolean, @b(1), 0.5
print b(1)
peek( boolean, @b(3) ) = false
print b(3)
if peek( boolean, @b(0) ) then print "y"
dim as boolean q = peek( boolean, @b(0) )
print q, not peek( boolean, @b(0) )
dim as long l = peek( boolean, @b(0) )
print l
dim as boolean x1 = true
dim as boolean ptr bp = @x1
print peek( boolean, bp ), peek( boolean, cast( integer, bp ) )
dim as boolean f0
poke boolean, bp, f0 : print x1
