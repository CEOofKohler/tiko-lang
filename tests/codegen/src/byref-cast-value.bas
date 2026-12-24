'' A cast that hands back a REFERENCE, read as a value, bound as a variable, and into a byval UDT.
type U : a as long : b as long : end type
type D : z as double = 2.5 : declare operator cast( ) byref as double : end type
operator D.cast( ) byref as double : return z : end operator
type L : z as long = 5 : declare operator cast( ) byref as long : end type
operator L.cast( ) byref as long : return z : end operator
type B : z as boolean = true : declare operator cast( ) byref as boolean : end type
operator B.cast( ) byref as boolean : return z : end operator
type P : z as long ptr : declare operator cast( ) byref as long ptr : end type
operator P.cast( ) byref as long ptr : return z : end operator
type N : v as U : declare operator cast( ) byref as U : end type
operator N.cast( ) byref as U : return v : end operator
type S : z as string : declare operator cast( ) byref as string : end type
operator S.cast( ) byref as string : return z : end operator
type T : t as long : declare constructor( byval x as U ) : end type
constructor T( byval x as U ) : t = x.a + x.b : end constructor
type W : v as U : declare property q( byval x as U ) : end type
property W.q( byval x as U ) : v = x : end property
type V : a as U : declare operator cast( ) as U : end type
operator V.cast( ) as U : return type<U>( a.b, a.a ) : end operator

sub byv( byval x as U ) : print x.a; x.b : end sub
sub inc( byref x as long ) : x += 1 : end sub
sub num( byval x as double ) : print x : end sub
sub deref( byval x as long ptr ) : print *x : end sub
sub rz( byref x as zstring ) : x[ 0 ] = asc( "X" ) : end sub
sub zp( byval x as zstring ptr ) : (*x)[ 1 ] = asc( "Y" ) : end sub
function rt( byref x as V ) as U : return x : end function
function rf( byref x as V ) as U : function = x : end function

dim as D d1 : dim as L l1 : dim as B b1 : dim as P p1 : dim as N n1 : dim as S s1 : dim as V v1
dim as long g = 77 : p1.z = @g : n1.v = type<U>( 3, 4 ) : v1.a = type<U>( 1, 2 )
s1.z = "abcdef"
print d1 + 1, 1 - d1, d1 * 2, l1 + 1, -l1
dim as long i = l1 : print i;
i = 1 : i += d1 : print i;
i = b1 : print i
num( l1 ) : num( d1 )
inc( l1 ) : inc l1 : print l1.z
deref( p1 )
if l1 = 7 then print "seven"
byv( n1 ) : byv n1
dim as T t1 = n1 : print t1.t
dim as T t2( 0 to 1 ) = { n1, type<U>( 1, 1 ) } : print t2( 0 ).t; t2( 1 ).t
rz( str( s1 ) ) : zp( str( s1 ) ) : print s1.z
byv( rt( v1 ) ) : byv( rf( v1 ) ) : byv( v1 )
dim as sub( byval x as U ) pb = @byv : pb( v1 )
dim as W w1 : w1.q = v1 : print w1.v.a; w1.v.b
