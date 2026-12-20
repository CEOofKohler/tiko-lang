'' A value beside a call that changes it is read AFTER the call, as fbc 1.10.1 reads it. G sets
'' everything to its '3' state; '1' is what it held before. value-after-call-run.test has fbc's
'' own output. The calls print their names, so the order they are made in shows too.

type XY : x as long : y as long : end type
type XYC : x as long : y as long : declare constructor( byval a as long, byval b as long ) : end type
constructor XYC( byval a as long, byval b as long ) : x = a : y = b : end constructor
type NUM : v as long : declare operator cast( ) as long : end type
operator NUM.cast( ) as long : print "c"; : return v : end operator
type OBJ : s as string : declare constructor( byref x as string ) : declare destructor( ) : end type
constructor OBJ( byref x as string ) : s = x : end constructor
destructor OBJ( ) : print "~"; s; : end destructor

dim shared k as long, d as double, s as string, s2 as string, n as NUM
dim shared w as wstring * 16, z as zstring * 16
dim shared a( any ) as long, t( 0 to 3 ) as string, u as XY, p as long ptr, ps as string ptr
dim shared pa( 0 to 3 ) as long

sub Ini( byval v as long )
    k = v : d = v + 0.5 : s = "s" & v : s2 = "t" & v : w = "w" & v : z = "z" & v : n.v = v
    redim preserve a( 0 to 3 + v )
    for i as long = 0 to 3 : a( i ) = v * 10 + i : pa( i ) = a( i ) : next
    p = @pa( 0 ) : u.x = v
end sub
function G( byval r as long = 7 ) as long : print "G"; : Ini( 3 ) : return r : end function
function Gst( byref r as string = "+" ) as string : print "G"; : Ini( 3 ) : return r : end function
function I( byval r as long ) as long : print "I"; : return r : end function
function J( byval r as long ) as long : print "J"; : return r : end function
function Sa( byref r as string ) as string : print r; : return r : end function
sub Show( byval x as long, byval y as long ) : print x; y; : end sub
sub ShowRef( byref x as const long, byref y as const long ) : print x; y; : end sub
function Ret( ) as string : return s & s2 & Gst( ) : end function
function Fun( ) as string : function = s & s2 & Gst( ) : end function
sub ByRf( byref x as string ) : x = s & s2 & Gst( ) : print x : end sub
function Mk( byref x as string ) as OBJ : return OBJ( x ) : end function

#macro Case_( nm, stmt... )
Ini( 1 )
print nm; " ";
scope
stmt
end scope
print
#endmacro

'' ---- numbers
Case_( "add", print k + G( ) )
Case_( "expr", print ( k * 2 + d ) * G( ) + k )
Case_( "element", print a( 1 ) + G( ) )
Case_( "element index", print a( k ) + G( ) )
Case_( "compare", print a( 1 ) < G( 20 ) )
Case_( "field", print u.x + G( ) )
Case_( "deref", print *p + G( ) )
Case_( "pointer index", print p[ 1 ] + G( ) )
Case_( "cast", print n + G( ) )
Case_( "negate", print -k + G( ) )
Case_( "convert", print cint( d ) + abs( k ) + G( ) )
Case_( "power", print k ^ G( 2 ) )
Case_( "constants", print d * 2.5 * G( ) * 4.0 + d )
Case_( "two calls", print I( 1 ) + k + G( ) + k )
Case_( "iif", print iif( k = 1, 10, 20 ) + G( ) )
Case_( "andalso", print ( k = 3 ) andalso ( G( ) = 7 ) )
Case_( "let index", a( G( 2 ) ) = k + I( 5 ) : print a( 2 ); )
Case_( "no change", print G( ) + k )

'' ---- arguments
Case_( "args", Show( k, G( ) ) )
Case_( "args left", Show( G( ), k ) )
Case_( "args byref", ShowRef( G( ), k ) )
Case_( "args byref temp", ShowRef( G( ), k + 1 ) )
Case_( "args order", Show( I( 1 ), J( 2 ) ) )
Case_( "ctor", dim x as XYC = XYC( G( ), k ) : print x.x; x.y; )
Case_( "ctor order", dim x as XYC = XYC( I( 1 ), J( 2 ) ) : print x.x; x.y; )
Case_( "list", dim x as XY = type( k, G( ) ) : print x.x; x.y; )
Case_( "left", print left( Gst( "abcdef" ), k ) )
Case_( "mid", print mid( Gst( "abcdef" ), k, 2 ) )
Case_( "hex", print hex( G( 255 ), k ) )
Case_( "chr", print chr( 64 + k, G( 65 ) ) )
Case_( "instrrev", print instrrev( Gst( "ababab" ), "a", k ) )

'' ---- strings
Case_( "chain", print s & Gst( ) )
Case_( "chain 3", print s & s2 & Gst( ) )
Case_( "chain number", print k & " " & s & Gst( ) & k )
Case_( "chain str", print str( a( 1 ) ) & G( ) )
Case_( "chain order", print Sa( "a" ) & Sa( "b" ) & Sa( "c" ) )
Case_( "chain wide", dim x as string = w & s & Gst( ) : print x )
Case_( "chain zstring", print z & s & Gst( ) & z )
Case_( "init", dim x as string = s & s2 & Gst( ) : print x )
Case_( "init var", var x = s & k & Gst( ) & k : print x )
Case_( "return", print Ret( ) )
Case_( "function", print Fun( ) )
Case_( "let", dim x as string : x = s & s2 & Gst( ) : print x )
Case_( "let order", dim x as string : x = Sa( "a" ) & Sa( "b" ) & Sa( "c" ) : print x )
Case_( "let element", t( 1 ) = s & s2 & Gst( ) : print t( 1 ) )
Case_( "let pointer", ps = @t( 2 ) : *ps = s & s2 & Gst( ) : print t( 2 ) )
Case_( "let byref", dim x as string : ByRf( x ) )
Case_( "let self", dim x as string = "q" : x = x & s & Gst( ) : print x )
Case_( "let zstring", dim x as zstring * 16 : x = s & s2 & Gst( ) : print x )
Case_( "let wstring", dim x as wstring * 16 : x = w & s & Gst( ) : s = x : print s )
Case_( "append", dim x as string = "q" : x &= s & Gst( ) : print x )
Case_( "append 3", dim x as string = "q" : x &= s & k & Gst( ) & k : print x )
Case_( "append pointer", t( 2 ) = "q" : ps = @t( 2 ) : *ps &= s & s2 & Gst( ) : print t( 2 ) )
Case_( "compare string", print s = Gst( "s3" ) )
Case_( "compare order", print Sa( "a" ) < Sa( "b" ) )
Case_( "compare chain", print s & k = Gst( "s33" ) )
Case_( "swap string", swap t( I( 1 ) ), t( J( 2 ) ) )
Case_( "swap number", swap a( I( 1 ) ), a( J( 2 ) ) )
Case_( "destroy", print Mk( "a" ).s & Mk( "b" ).s )
Case_( "no call", dim x as string = s & s2 & k : print x )
