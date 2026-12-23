'' 'typeof( .member )' inside a WITH, everywhere 'typeof' goes. See ../typeof-with-run.test.
type I2
	f as longint
	z as zstring * 7
end type
type T
	q as short
	s as string
	inner as I2
	a( 0 to 2 ) as long
	p as long ptr
	b as ubyte : bf : 3 as ulong
	declare function m( ) as single
	declare property pr( ) as double
	declare sub inside( )
end type
type V
	q as longint
	k as T
end type
function T.m( ) as single : return 1 : end function
property T.pr( ) as double : return 1 : end property
sub T.inside( )
	with this : dim x as typeof( .q ) : print "in"; sizeof( x ) : end with
end sub
function mk( ) as T : dim r as T : r.q = 3 : return r : end function
type q as double
type q9 as double
dim t1 as T, v1 as V, pt as T ptr = @t1, arr( 0 to 3 ) as T
#macro mm( e )
	scope : dim x as typeof( e ) : print sizeof( x ); : end scope
#endmacro

with t1
	dim x as typeof( .q ), y as typeof( .q ) ptr = @.q, n( 0 to 1 ) as typeof( .inner.f )
	print sizeof( x ); sizeof( *y ); sizeof( n( 0 ) )
	print sizeof( typeof( .q ) ); len( typeof( .q ) ); sizeof( typeof( .q ) ptr ); cast( typeof( .q ), 5 )
	y = new typeof( .q )( 6 ) : print *y; : delete y
	print *cptr( typeof( .q ) ptr, @.q ); type<typeof( .q )>( 7 ); offsetof( typeof( .inner ), z )
	print sizeof( typeof( .a( 0 ) ) ); sizeof( typeof( .a ) ); sizeof( typeof( .p ) ); sizeof( typeof( *.p ) );
	print sizeof( typeof( .bf ) ); sizeof( typeof( .m ) ); sizeof( typeof( .pr ) ); sizeof( typeof( .inner.z ) )
	mm( .q ) : mm( .inner.f ) : print
	dim st as typeof( .s ) = "hi" : print st
end with
with v1
	with .k : print sizeof( typeof( .q ) ); : end with
	print sizeof( typeof( .q ) ); sizeof( typeof( .k.q ) ); sizeof( typeof( .k.inner.f ) ); sizeof( typeof( .k.a( 1 ) ) )
end with
with *pt : print sizeof( typeof( .q ) ); : end with
with arr( 1 ) : print sizeof( typeof( .q ) ); : end with
with mk( ) : dim x as typeof( .q ) = .q : print sizeof( x ); x : end with
var w = mk( ) : with w : print sizeof( typeof( .q ) ) : end with
t1.inside( )
dim o as typeof( .q9 ) : print sizeof( o )
