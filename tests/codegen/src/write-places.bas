'' What 'swap', 'read', 'lset', 'mid' and an assignment write to: a byref function's bare name, and a
'' conversion that converts nothing. See ../write-places-run.test.
type W2
	n as long
	declare function R( ) byref as long
	declare sub X( )
end type
type C1
	n as long
	declare operator cast( ) byref as long
end type
enum En : e0 : e1 : e2 : end enum
namespace NS
	dim shared k as long = 1
	function nb( ) byref as long : return k : end function
end namespace
dim shared g as long = 8, hold as string
function fb( ) byref as long : return g : end function
function ft( ) byref as string : return hold : end function
function ov overload( byval a as long ) byref as long : static q as long : return q : end function
function ov( ) byref as long : return g : end function
function W2.R( ) byref as long : return n : end function
sub W2.X( ) : dim a as long = 70 : swap R, a : print "X"; n; a : end sub
operator C1.cast( ) byref as long : return n : end operator
sub inc_( byref a as long ) : a += 1 : end sub
data 5, 6

dim z as long = 4, i as integer = 3, d as double = 1.5, b as boolean = true, b2 as boolean
swap fb, z                : print "a"; g; z
swap z, ( fb )            : print "b"; g; z
swap NS.nb, z             : print "c"; NS.k; z
swap ov, z                : print "d"; g; z
dim w as W2 : w.n = 60
w.X( )
swap w.R, z               : print "e"; w.n; z
read fb, z                : print "f"; g; z
( fb ) = 11               : print "g"; g
fb += 1 : NS.nb *= 2      : print "h"; g; NS.k
inc_ fb : inc_ w.R : inc_ NS.nb : print "i"; g; w.n; NS.k
scope
	dim byref r as long = fb
	r = 21                : print "j"; g
end scope
hold = "abc"
mid( ft, 1, 1 ) = "z"     : print "k "; hold
ft[ 1 ] = 66              : print "l "; hold; ft[ 0 ]
lset ft, "q"              : print "m [" & hold & "]"

dim j as integer = 9, l as longint = 10, e as En = e2, p as long ptr, u as string = "uu", s as string = "ss"
swap cint( i ), j         : print "n"; i; j
swap clngint( i ), l      : print "o"; i; l
swap cint( e ), i         : print "p"; e; i
swap cbool( b ), b2       : print "q "; b; " "; b2
swap cast( integer, p ), i : print "r"; cint( p ); i
swap cdbl( d ), d         : print "s"; d
dim c as C1 : c.n = 30
swap clng( c ), z         : print "t"; c.n; z
swap str( s ), u          : print "u "; s; " "; u
swap str( str( s ) ), ( u ) : print "v "; s; " "; u
dim zs as zstring * 8 = "zs", f5 as string * 5 = "five", ws as wstring * 8 = "ws", wt as wstring * 8 = "wt"
swap str( zs ), u         : print "w "; zs; " "; u
swap u, str( f5 )         : print "x "; u; " "; f5
swap wstr( ws ), wt       : print "y "; str( ws ); " "; str( wt )
str( s ) = "new" : str( s ) &= "er" : print "z "; s
mid( str( zs ), 1, 1 ) = "M" : print "1 "; zs
lset str( s ), "ls"       : print "2 [" & s & "]"
cint( i ) = 5 : cast( integer, p ) = 7 : print "3"; i; cint( p )
