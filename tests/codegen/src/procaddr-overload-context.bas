'' '@v' OVER AN OVERLOAD SET, wherever its target's type is known.
sub v overload( ) : print "none" : end sub
sub v( byval a as long ) : print a; " long" : end sub
type tc as sub( byval as long )
type cb as sub( byval as tc )
type r : a as long : f as tc = @v : end type
type o : z as long : in as r : g as tc : w( 0 to 1 ) as tc : end type
type pr : a as long : f as tc : end type
type po : z as long : in as pr : g as tc : w( 0 to 1 ) as tc : end type
function f1( ) as tc : return @v : end function
function f2( ) as tc : function = @v : end function
function f3( ) as tc : f3 = procptr( v ) : end function
sub run2( byval x as tc = @v ) : x( 9 ) : end sub
dim shared sh( 0 to 1 ) as tc = { @v, @v }
dim shared sr as pr = ( 1, @v )
f1( )( 1 ) : f2( )( 2 ) : f3( )( 3 )
dim ar( 0 to 1, 0 to 1 ) as tc = { { @v, @v }, { @v, @v } }
ar( 1, 1 )( 4 ) : sh( 1 )( 5 ) : sr.f( 6 )
dim k as long = 1, p as tc = iif( k, @v, @v )
p( 7 ) : p = ( iif( k, ( @v ), @v ) ) : p( 8 )
run2( ) : run2( iif( k, @v, @v ) )
dim c as cb = @run2 : c( @v ) : cptr( cb, @run2 )( @v )
dim q as po = ( 1, ( 2, @v ), @v, { @v, @v } )
q.in.f( 10 ) : q.g( 11 ) : q.w( 1 )( 12 )
q.in = type<pr>( 1, @v ) : q.in.f( 13 ) : q.in = type( 1, @v ) : q.in.f( 14 )
dim d as r : d.f( 15 )
dim n as tc ptr = new tc( @v ) : ( *n )( 16 ) : delete n
