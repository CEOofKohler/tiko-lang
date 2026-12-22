'' What may follow a 'peek', and what WITH and parentheses make of the rest.
type D1 : as long j, k : end type
type P1 : as long ar( 3 ) : as long ptr pf : as D1 ptr pd : as D1 dd : declare function m( ) as long : end type
function P1.m( ) as long : return ar( 0 ) : end function
dim as long v = 7
dim as long ptr p = @v
dim as D1 d = ( 5, 6 )
dim as D1 ptr dp = @d
dim as P1 u : u.ar( 0 ) = 1 : u.ar( 2 ) = 12 : u.pf = @v : u.pd = @d : u.dd.k = 4
print peek( P1, @u ).ar( 2 ); peek( P1, @u ).m( ); peek( P1, @u ).dd.k; *peek( P1, @u ).pf
print (peek( long ptr, @p ))[0]; *peek( long ptr, @p ); (peek( D1 ptr, @dp ))->k; (peek( P1, @u ).pf)[0]
print (peek( const D1, dp )).j; peek( const long, @v )
with peek( const D1, dp ) : print .j; .k : end with
with peek( P1, @u ) : print .pf[0]; .pd->k; .dd.k; .ar( 2 ) : end with
with peek( P1, @u ).dd : print .k : end with
