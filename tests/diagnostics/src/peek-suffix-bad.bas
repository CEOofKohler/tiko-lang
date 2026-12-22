type D1 : as long j, k : end type
type P1 : as long ptr pf : as D1 ptr pd : as D1 dd : end type
type CD as const D1
dim as long v = 7
dim as long ptr p = @v
dim as D1 d = ( 5, 6 )
dim as D1 ptr dp = @d
dim as P1 u : u.pf = @v : u.pd = @d
print peek( long ptr, @p )[0]
print peek( D1 ptr, @dp )->j
print peek( P1, @u ).pf[0]
print peek( P1, @u ).pd->k
print peek( const D1, dp ).j
print peek( CD, dp ).j
print peek( D1, dp ).j
print (peek( const D1, dp )).j
