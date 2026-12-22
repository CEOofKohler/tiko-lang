type P1 : x as long : end type
namespace N : type T : v as long : end type : type L as long : end namespace
sub h overload( byval a as long ptr ) : print "lp" : end sub
sub h( byval a as boolean ) : print "b" : end sub
sub h( byval a as long ) : print "l" : end sub
sub h( byref a as P1 ) : print "P1" : end sub
sub h( byref a as string ) : print "s" : end sub
dim as long v = 5
dim as long ptr p = @v
dim as P1 u : u.x = 3
dim as boolean b = true
dim as string s = "q"
h( peek( long ptr, @p ) ) : h( peek( boolean, @b ) ) : h( peek( P1, @u ) ) : h( peek( string, @s ) ) : h( peek( N.L, @v ) )
print @peek( long ptr, @p ) = @p
with peek( P1, @u ) : print .x : .x = 4 : end with
print u.x
peek( P1, @u ).x = 9 : print u.x
peek( P1, @u ).x += 1 : print u.x
print sizeof( peek( P1, @u ) ), len( peek( string, @s ) )
var w = peek( P1, @u ) : print w.x
var w2 = peek( long ptr, @p ) : print *w2
dim as N.T nt
poke N.T, @nt, type<N.T>( 6 ) : print nt.v
poke typeof( u ), @u, w : print u.x
poke long, @v, peek( N.L, @u ) : print v
if b then poke boolean, @b, false else poke boolean, @b, true
print b
if b = false then poke boolean, @b, 1 : print b
function FP( byval q as any ptr ) as long ptr : return peek( long ptr, q ) : end function
print *FP( @p )
print iif( peek( boolean, @b ), 1, 2 )
print str( peek( boolean, @b ) ); " "; peek( string, @s ) & "z"
