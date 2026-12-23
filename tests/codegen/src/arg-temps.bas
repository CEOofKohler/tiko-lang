'' A RESULT THAT POINTS INTO ONE OF ITS CALL'S STRING COPIES, read later in the statement, after
'' other copies were made. See tests/codegen/arg-temps-windows-run.test.
type H : as zstring ptr p : end type
type U : as string t : declare constructor( byref s as string ) : declare destructor( ) : end type
constructor U( byref s as string ) : t = s : end constructor
destructor U( ) : t = "gone" : end destructor

function bv( byval s as string ) as zstring ptr : return strptr( s ) : end function
function br( byref s as string ) as zstring ptr : return strptr( s ) : end function
function ad( byval s as string ) as integer : return cast( integer, strptr( s ) ) : end function
function hh( byval s as string ) as H : dim as H r : r.p = strptr( s ) : return r : end function
function rs( byval s as string ) byref as string : return s : end function
function wp( byref w as wstring ) as wstring ptr : return @w : end function
function ut( byref x as U ) as zstring ptr : return strptr( x.t ) : end function
function n( byval s as string ) as long : return len( s ) : end function

sub two( byref tag as string, byval a as zstring ptr, byval b as string, byval c as string )
	print tag; " "; *a; " "; b; " "; c
end sub
sub twow( byref tag as string, byval a as wstring ptr, byval b as string, byval c as string )
	print tag; " "; str( *a ); " "; b; " "; c
end sub

sub loops( byval k as long )
	dim as string s = "abc", t = "defghi"
	while n( s ) < k : k -= 1 : if k = 20 then exit while
	wend
	do : k += 1 : if k = 50 then print "out" : return
	loop until n( s ) + n( t ) < k
	for i as long = n( s ) to n( t ) step n( "x" ) : if i = 5 then exit for
		print i;
	next
	print k; iif( k > 10, n( s ), n( t ) ); n( s ) = 3 andalso n( t ) = 6
	select case *bv( s ) : case "abc" : print "abc" : case else : print "wrong" : end select
	select case n( t ) : case 6 : return : end select
	print "wrong"
end sub

dim as string s = string( 29, "A" ), t = string( 29, "b" ), v = string( 29, "c" )
dim as zstring * 40 z = s
dim as function( byval s as string ) as zstring ptr f = @bv
two( "byval", bv( s ), t, v )
two( "byref", br( z ), t, v )
two( "pointer", f( s ), t, v )
two( "integer", cast( zstring ptr, ad( s ) ), t, v )
two( "field", hh( s ).p, t, v )
two( "byref result", rs( s ), t, v )
two( "object", ut( type<U>( s ) ), t, v )
two( "nested", bv( *bv( s ) & *bv( t ) ), t, v )
twow( "wide", wp( s ), t, v )
print *bv( s ) & *bv( t ) & *bv( v )
loops( 5 ) : loops( 97 ) : loops( 1 ) : loops( 40 )
