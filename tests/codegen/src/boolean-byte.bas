'' The byte each way of writing a boolean leaves: 1 for true, a static initialiser's and NEW's too.
#macro sh( n, e )
    print n; " "; *cptr( ubyte ptr, @(e) ); iif( (e) = true, " eq", " ne" ); cint( e )
#endmacro
type U1 : as boolean f = true : as boolean g : end type
type U2 : as boolean a, b : end type
type B1 : as long n : as boolean f( 1 ) : end type
dim shared as boolean g1 = true, g2 = -1, g3 = 1, g4 = cbool( 5 )
dim shared as boolean ga( 2 ) = { true, -1, 1 }
dim shared as U2 gu = ( true, -1 )
dim shared as B1 gb = ( 1, { true, -1 } )
dim shared as U2 gua( 1 ) = { ( true, 1 ), ( -1, true ) }
const as boolean K = true
dim shared as boolean gk = K, gn = not false
function fr( ) as boolean : return true : end function
function ff( ) as boolean : function = -1 : end function
function fb( ) byref as boolean : static as boolean z = true : return z : end function
sub pv( byval x as boolean ) : sh( "byval", x ) : end sub
sub pr( byref x as const boolean ) : sh( "byref", *cptr( boolean ptr, @x ) ) : end sub
sub pd( byval x as boolean = true, byref y as boolean = true ) : sh( "dflt", x ) : sh( "dfltr", y ) : end sub
sub sts( )
    static as boolean s1 = true, s2 = -1, s3 = 1
    static as boolean sa( 1 ) = { true, -1 }
    static as U2 su = ( true, -1 )
    sh( "s1", s1 ) : sh( "s2", s2 ) : sh( "s3", s3 ) : sh( "sa0", sa( 0 ) ) : sh( "sa1", sa( 1 ) ) : sh( "sua", su.a ) : sh( "sub", su.b )
end sub
sh( "g1", g1 ) : sh( "g2", g2 ) : sh( "g3", g3 ) : sh( "g4", g4 ) : sh( "ga0", ga( 0 ) ) : sh( "ga1", ga( 1 ) ) : sh( "ga2", ga( 2 ) )
sh( "gua", gu.a ) : sh( "gub", gu.b ) : sh( "gb0", gb.f( 0 ) ) : sh( "gb1", gb.f( 1 ) ) : sh( "gua1", gua( 0 ).b ) : sh( "gua2", gua( 1 ).a ) : sh( "gk", gk ) : sh( "gn", gn )
sts( )
dim as long one = 1, five = 5
dim as boolean l1 = true, l2 = -1, l3 = one, l4 = five, l5 = (one = 1), l6 = K, l7 = not false
dim as boolean la( 2 ) = { true, -1, five }
dim as U1 u : dim as U2 u2v = type<U2>( -1, true )
dim as U2 v = ( true, five )
sh( "l1", l1 ) : sh( "l2", l2 ) : sh( "l3", l3 ) : sh( "l4", l4 ) : sh( "l5", l5 ) : sh( "l6", l6 ) : sh( "l7", l7 )
sh( "la0", la( 0 ) ) : sh( "la1", la( 1 ) ) : sh( "la2", la( 2 ) ) : sh( "uf", u.f ) : sh( "u2f", u2v.a ) : sh( "u2g", u2v.b ) : sh( "va", v.a ) : sh( "vb", v.b )
dim as boolean m
m = iif( one, true, false ) : sh( "iif", m )
m = iif( one, l1, false ) : sh( "iifm", m )
m = (one andalso true) : sh( "ands", m )
m = cbool( 1 ) andalso cbool( -1 ) : sh( "ands2", m )
m = cbool( 0 ) orelse cbool( 1 ) : sh( "ors", m )
m = l1 and true : sh( "and", m )
m = l1 xor false : sh( "xor", m )
m = l1 eqv true : sh( "eqv", m )
m = l1 imp true : sh( "imp", m )
m = not l1 : sh( "not", m ) : m = not m : sh( "notnot", m )
m = fr( ) : sh( "fr", m ) : m = ff( ) : sh( "ff", m ) : m = fb( ) : sh( "fb", m )
fb( ) = -1 : m = fb( ) : sh( "fbw", m )
m = cbool( "true" ) : sh( "cbs", m )
m = 3.5 : sh( "dbl", m )
m = (l1 = l2) : sh( "eq", m )
m or= true : sh( "or=", m ) : m and= true : sh( "and=", m ) : m xor= false : sh( "xor=", m )
swap l1, m : sh( "swap", l1 )
pv( true ) : pv( -1 ) : pv( five ) : pr( true ) : pd( ) : pv( iif( one, true, false ) )
dim as boolean ptr h = new boolean( true ) : sh( "new", *h ) : *h = five : sh( "der", *h )
dim as boolean ptr h3 = new boolean( -1 ) : sh( "new-1", *h3 )
redim as boolean rd( 1 ) : rd( 0 ) = true : rd( 1 ) = five : sh( "rd0", rd( 0 ) ) : sh( "rd1", rd( 1 ) )
var w1 = true : sh( "var", w1 ) : var w2 = iif( one, true, false ) : sh( "var2", w2 )
type BF : as boolean x : 1 : as boolean y : 1 : end type
dim as BF bf : bf.x = true : bf.y = five : m = bf.x : sh( "bf", m ) : m = bf.y : sh( "bfy", m )
if (one andalso true) = true then print "ok1" else print "no1"
if iif( one, true, false ) = true then print "ok2" else print "no2"
select case iif( one, true, false ) : case true : print "ok3" : case else : print "no3" : end select
select case (one = 1) : case true : print "ok4" : case else : print "no4" : end select
select case true : case l1 : print "ok5" : case else : print "no5" : end select
print cint( iif( one, true, false ) ); cint( fr( ) ); cint( cbool( 1 ) andalso cbool( 1 ) ); true; g2
for b as long = 0 to 1 : print iif( b, true, false ); " "; : next
dim as boolean ptr pg = @g2 : print *pg = true; cint( *pg ); pg[0] = true
