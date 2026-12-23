'' A CALL THROUGH AN EXPRESSION: a cast, parentheses, a dereference, an array element, a result.
type u : n as long : d as double : e as double : end type
type sr : n as short : end type
type st : k as long : s as string : end type
type t
	s as string
	declare constructor( ) : declare constructor( byref o as const t ) : declare destructor( )
	declare operator let( byref o as const t )
end type
dim shared live as long, gl as long = 7, gob as t, gstr as string, gst as st
constructor t( ) : live += 1 : end constructor
constructor t( byref o as const t ) : live += 1 : s = o.s : end constructor
destructor t( ) : live -= 1 : end destructor
operator t.let( byref o as const t ) : s = o.s : end operator
function fl( byval a as long ) as long : return a : end function
function fstr( byval a as long ) as string : return "s" + str( a ) : end function
function fz( byval a as long ) as zstring ptr : return @"zed" : end function
function fu( byval a as long ) as u : return type<u>( a, 1.5, 2.5 ) : end function
function fr( byval a as long ) as sr : return type<sr>( a ) : end function
function fst( byval a as long ) as st : dim x as st : x.k = a : x.s = "st" + str( a ) : return x : end function
function ft( byval a as long ) as t : dim x as t : x.s = "t" + str( a ) : return x : end function
function blng( byval a as long ) byref as long : return gl : end function
function bs( byval a as long ) byref as string : return gstr : end function
function bt( byval a as long ) byref as t : return gob : end function
function bst( byval a as long ) byref as st : return gst : end function
sub sb( byval a as long ) : print "sub"; a : end sub
type pl as function( byval as long ) as long
type ps as function( byval as long ) as string
type pt as function( byval as long ) as t
type pst as function( byval as long ) as st
type qt as function( byval as long ) byref as t
type qst as function( byval as long ) byref as st
type pd as function( byval a as long, byval b as long = 5 ) as long
function ad( byval a as long, byval b as long ) as long : return a * 10 + b : end function
function mk( byval a as long ) as pl : return @fl : end function
sub byv( byval x as st ) : x.s += "!" : print x.s : end sub

sub main_( )
	dim as any ptr p = procptr( fstr )
	print cptr( ps, p )( 4 ) & "!"; len( cptr( ps, p )( 44 ) ); " "; ucase( cast( ps, p )( 5 ) )
	dim s as string = cptr( function( byval as long ) as string, p )( 6 ), z as zstring * 9 = cptr( ps, p )( 7 )
	print s, z, *cptr( function( byval as long ) as zstring ptr, @fz )( 1 )
	print cptr( function( byval as long ) as u, @fu )( 3 ).n; cptr( function( byval as long ) as u, @fu )( 3 ).e;
	print cptr( function( byval as long ) as sr, @fr )( 9 ).n
	print cptr( pst, @fst )( 1 ).s, cptr( pt, @ft )( 2 ).s, cptr( qst, @bst )( 0 ).s
	dim a as st = cptr( pst, @fst )( 3 ), b as t = cptr( pt, @ft )( 4 ), c as t = cptr( qt, @bt )( 0 )
	dim d as st = cptr( qst, @bst )( 0 )
	d.s += "+" : a = cptr( qst, @bst )( 0 ) : b = cptr( pt, @ft )( 5 )
	print a.s, b.s, c.s, d.s, gst.s
	byv( cptr( qst, @bst )( 0 ) ) : print gst.s
	cptr( pt, @ft )( 1 ) : cptr( ps, p )( 1 )
	cptr( sub( byval as long ), @sb )( 8 )
	cptr( function( byval as long ) byref as long, @blng )( 0 ) = 11
	cptr( function( byval as long ) byref as string, @bs )( 0 ) = "new"
	cptr( qt, @bt )( 0 ).s = "set"
	dim byref r as long = cptr( function( byval as long ) byref as long, @blng )( 0 )
	r += 1
	print gl, gstr, gob.s
	dim q as pt = @ft, pq as pt ptr = @q, ar( 0 to 1 ) as pt = { @ft, @ft }
	print ( q )( 1 ).s, ( *pq )( 2 ).s, pq[ 0 ]( 3 ).s, ar( 1 )( 4 ).s
	print mk( 1 )( 5 ), cptr( function( byval as long ) as pl, @mk )( 1 )( 6 )
	print cptr( pd, @ad )( 1 ), cptr( function( byval as long, byval as long = 8 ) as long, @ad )( 1 )
end sub
gstr = "old" : gob.s = "gt" : gst.s = "gst"
main_( )
print live
print cptr( pst, @fst )( 9 ).s, cptr( pt, @ft )( 9 ).s, live
