'' The byte a boolean gets from true, a comparison and a number.
type TI : as boolean f = true : end type
type TU : as boolean f : as long n : end type
type P
    as boolean f
    declare property v( ) as boolean
    declare property v( byval x as boolean )
end type
property P.v( ) as boolean : return this.f : end property
property P.v( byval x as boolean ) : this.f = x : end property
#macro s( n, e )
    print n; *cptr( ubyte ptr, @(e) ); " "; (e) = true
#endmacro
function f1( ) as boolean : function = -1 : end function
function f2( ) as boolean : return true : end function
sub a( byval x as boolean = -1 ) : s( "arg", x ) : end sub
dim shared as boolean sh( 1 ) = { true, -1 }
dim as long one = 1
dim as boolean b, t = true, n
b = true : s( "true", b ) : b = -1 : s( "-1", b ) : b = (one = 1) : s( "cmp", b ) : b = 256 * one : s( "256", b )
b = f1( ) : s( "f1", b ) : b = f2( ) : s( "f2", b ) : a( ) : a( one = 1 )
b = false : b eqv= n : s( "eqv", b ) : b = false : b imp= n : s( "imp", b )
b = false : b or= true : s( "or", b ) : b xor= true : s( "xor", b ) : b = true : b andalso= true : s( "andalso", b )
b = iif( one = 1, true, false ) : s( "iif", b ) : b = iif( one, one = 1, n ) : s( "iif", b )
b = not n : s( "not", b ) : b = t eqv true : s( "eqv", b )
dim as TI ti1 : s( "field", ti1.f ) : dim as TU u2 = ( -1, 2 ) : s( "list", u2.f ) : u2 = type<TU>( (one = 1), 2 ) : s( "type", u2.f )
dim as P p1 : p1.v = -1 : s( "let", p1.f ) : p1.f = false : p1.v = not p1.v : s( "prop", p1.f )
s( "shared", sh( 0 ) ) : s( "shared", sh( 1 ) )
dim as boolean ar( 1 ) = { true, one = 1 } : s( "array", ar( 0 ) ) : s( "array", ar( 1 ) )
b = false : swap b, t : s( "swap", b )
dim as boolean ptr h = new boolean( true ) : s( "new", *h ) : *h = -1 : s( "deref", *h ) : delete h
