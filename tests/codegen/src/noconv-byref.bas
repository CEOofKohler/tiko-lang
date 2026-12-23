'' See ../noconv-byref-run.test.
type TA
	as string s
	declare operator cast( ) byref as string
end type
operator TA.cast( ) byref as string : return s : end operator
type TB
	as string s
	declare operator cast( ) as string
end type
operator TB.cast( ) as string : return s : end operator
type TC
	as integer n
	declare constructor( byref x as string )
	declare constructor( byval x as zstring ptr, byval k as integer )
	declare operator +=( byref x as string )
end type
constructor TC( byref x as string ) : x += "c" : end constructor
constructor TC( byval x as zstring ptr, byval k as integer ) : ( *x )[ 0 ] = 88 : end constructor
operator TC.+=( byref x as string ) : x += "=" : end operator
sub incs( byref a as string ) : a += "!" : end sub
sub inci( byref a as integer ) : a += 1 : end sub
sub incl( byref a as long ) : a += 1 : end sub
sub incd( byref a as double ) : a += 1 : end sub
sub incz( byref a as zstring ) : a[ 0 ] = 90 : end sub
sub incw( byref a as wstring ) : a[ 0 ] = 90 : end sub
sub zp( byval a as zstring ptr ) : ( *a )[ 0 ] = 89 : end sub
sub wp( byval a as wstring ptr ) : ( *a )[ 0 ] = 89 : end sub
dim as string s = "abc"
dim as zstring * 9 z = "abc"
dim as wstring * 9 w = wstr( "abc" )
dim as string * 5 f = "abc"
dim as string a( 1 ) = { "p", "q" }
dim as integer i = 1
dim as uinteger u = 1
dim as long l = 1
dim as double d = 1
incs str( s ) : print s
incs( str( s ) ) : print s
incs( ( str( str( s ) ) ) ) : print s
incs cast( string, s ) : print s
incs str( a( 1 ) ) : print a( 0 ); a( 1 )
incs str( s & "x" ) : print s
incs str( i ) : print i
incs str( z ) : print z
incz str( z ) : print z
incw wstr( w ) : print str( w )
inci cint( i ) : print i
inci( cast( integer, i ) ) : print i
incl clng( l ) : print l
inci cint( l ) : print l
incl clng( i ) : print i
incd cdbl( d ) : print d
zp str( s ) : print s
s = "abc" : zp cast( string, s ) : print s
z = "abc" : zp str( z ) : print z
zp str( f ) : print f
wp wstr( w ) : print str( w )
s = "abc"
dim as TC v = TC( str( s ) ) : print s
v += str( s ) : print s
dim as TC v2 = TC( str( s ), 1 ) : print s
dim as TA ta1 : ta1.s = "abc"
dim as TB tb1 : tb1.s = "abc"
incs str( ta1 ) : print ta1.s
incs cast( string, ta1 ) : print ta1.s
incs str( tb1 ) : print tb1.s
dim as const string k = "k" & s
incs cast( string, k ) : print k
