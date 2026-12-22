type P1 : x as long : y as long : end type
enum EE : A1 = 3 : end enum
type fp as function( as long ) as long
type lp as long ptr
namespace N : type T : v as long : end type : end namespace
function ff( a as long ) as long : return a * 2 : end function
dim as long v = 42
dim as long ptr p = @v
dim as long ptr ptr pp = @p
print *peek( long ptr, @p )
print **peek( long ptr ptr, @pp )
print *peek( long pointer, @p )
dim as P1 u : u.x = 5 : u.y = 6
dim as P1 ptr up = @u
print peek( P1, @u ).y
print (peek( P1 ptr, @up ))->y
print *peek( const long ptr, @p )
print *peek( long const ptr, @p )
print peek( const long, @v )
dim as zstring * 6 z = "hello"
dim as zstring ptr zp = @z
print *peek( zstring ptr, @zp )
print peek( any ptr, @p ) = p
dim as EE e = A1
print peek( EE, @e )
dim as fp f = @ff
print peek( fp, @f ) = @ff
print peek( lp, @p ) = p
print peek( typeof( v ), @v )
print peek( typeof( p ), @p ) = p
print *peek( typeof( v ) ptr, @p )
print peek( unsigned long, @v )
print peek( integer ptr, @p ) = p
print peek( string ptr, @p ) = p
print peek( function( as long ) as long, @f ) = @ff
dim as N.T nt : nt.v = 77
print peek( N.T, @nt ).v
dim as N.T ptr np = @nt
print (peek( N.T ptr, @np ))->v
dim as P1 cc = peek( P1, @u )
print cc.x
