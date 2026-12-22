'' A boolean holding 5 or 2, copied and combined.
type TU : as boolean f : as long n : end type
type TM
    as boolean f
    declare function g( ) as boolean
    declare property p( ) as boolean
end type
#define by( e ) *cptr( ubyte ptr, @(e) )
#macro sh( n, e )
    print n; by( e ); " "; e; " "; (e) = true; cint( e ); " "; iif( e, "y", "n" ); " "; not (e)
#endmacro
function TM.g( ) as boolean : return f : end function
property TM.p( ) as boolean : return this.f : end property
function pv( byval x as boolean ) as boolean : sh( "byval", x ) : return x : end function
function fv( byref x as boolean ) as boolean : function = x : end function
function pu( byval x as TU ) as TU : return x : end function
dim shared as boolean gb
dim as boolean b, b2, r
by( b ) = 5 : by( b2 ) = 2
r = b : sh( "copy", r )
gb = b : sh( "shared", gb )
var v = b : sh( "var", v )
r = pv( b ) : sh( "result", r )
r = fv( b ) : sh( "byref", r )
r = cbool( b ) : sh( "cbool", r )
r = cast( boolean, b ) : sh( "cast", r )
r = iif( b2, b, false ) : sh( "iif", r )
print "ops "; b = b2; b <> b2
r = b and b2 : sh( "and", r )
r = b or b2 : sh( "or", r )
r = b xor b2 : sh( "xor", r )
r = b eqv b2 : sh( "eqv", r )
r = b imp b2 : sh( "imp", r )
r = not b : sh( "not", r )
r = b andalso b2 : sh( "andalso", r )
r = b orelse b2 : sh( "orelse", r )
r = b : r and= b2 : sh( "and=", r )
r = b : r xor= b2 : sh( "xor=", r )
dim as TU u : by( u.f ) = 5 : r = u.f : sh( "field", r )
dim as TU u2 = ( b, 1 ) : sh( "list", u2.f )
dim as TU u3 = pu( u ) : sh( "udt", u3.f )
dim as TM m : by( m.f ) = 5 : r = m.g( ) : sh( "method", r ) : r = m.p : sh( "property", r )
dim as boolean ar( 1 ) = { b, false } : ar( 1 ) = ar( 0 ) : sh( "array", ar( 1 ) )
swap b, b2 : sh( "swap", b ) : swap b, b2
print "sel ";
select case b : case true : print "T"; : case false : print "F"; : case else : print "E"; : end select
select case u.f : case true : print "T"; : case false : print "F"; : case else : print "E"; : end select
select case b : case b2 : print "2"; : case b : print "b"; : case else : print "E"; : end select
select case true : case b : print "b" : case else : print "E" : end select
if b then print "if" else print "else"
if b = true then print "eq" else print "ne"
while b : print "while" : exit while : wend
