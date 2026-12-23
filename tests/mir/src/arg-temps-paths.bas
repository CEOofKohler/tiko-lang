'' Where a call's string copies are freed when no statement end does it. See
'' tests/mir/arg-temps-paths.test.
type Pt : as long a, b : end type
function n( byval s as string ) as long : return len( s ) : end function
function mkp( byval s as string ) as Pt : return type<Pt>( len( s ), 2 ) : end function
function pp( byval s as string ) as Pt ptr : static as Pt q : q.a = len( s ) : return @q : end function
function rs( byval s as string ) byref as string : return s : end function
type F : as string s : as long k = n( "field" ) : end type

sub conds( byval k as long )
	while n( "w" ) < k : k -= 1 : wend
	do : k += 1 : loop until n( "d" ) < k
	for i as long = n( "f" ) to n( "to" ) : if i = k then return
	next
end sub
sub agg( byval k as long )
	dim as Pt p = iif( k, mkp( "a" ), mkp( "bb" ) )
end sub
sub bodies( byval k as long )
	select case rs( "s" ) : case "s" : if k = 1 then return
	end select
	with *pp( "w" ) : if .a = k then return
	end with
	for each ch as ubyte in rs( "e" ) : if ch = k then return
	next
end sub
dim as F x
conds( x.k ) : agg( 1 ) : bodies( 1 )
