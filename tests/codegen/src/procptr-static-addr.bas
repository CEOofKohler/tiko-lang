dim shared g as integer = 8
namespace N
    function F( a as integer ) as integer : return a + 1 : end function
    function R( ) byref as integer : return g : end function
end namespace
type B
    x as integer
    declare function M( a as integer ) as integer
    declare static function S( a as integer ) as integer
    declare property V( ) as integer
    declare property W( a as integer )
    declare property W( ) as integer
    declare function own( ) as any ptr
end type
function B.M( a as integer ) as integer : return x + a : end function
function B.S( a as integer ) as integer : return a + 2 : end function
property B.V( ) as integer : return x : end property
property B.W( ) as integer : return x : end property
property B.W( a as integer ) : x = a : end property
function B.own( ) as any ptr : return @W( ) : end function
function F overload( a as integer ) byref as integer : return g : end function
function F( ) byref as integer : return g : end function

'' A SHARED or STATIC pointer's initialiser: through a namespace, a type, an instance method's too.
dim shared pn as any ptr = @N.F
dim shared ps as function( as integer ) as integer = @B.S
dim shared pm( 0 to 1 ) as any ptr = { @B.M, @N.F }
static pv as any ptr = @B.V
print pn = @N.F, ps( 5 ), pm( 0 ) = @B.M, pm( 1 ) = pn, pv = @B.V

'' A byref function's own address, and the pointer's type is the function's: no warning.
dim q as function( ) byref as integer = @N.R
q( ) = 9 : print g

'' A property's accessor, the one declared first.
dim o as B : o.x = 6
dim get_ as function( byref as B ) as integer = @B.V( )
dim set_ as sub( byref as B, as integer ) = @B.W( )
print get_( o ) : set_( o, 7 ) : print o.x
print o.own( ) = @B.W, procptr( B.W( ) ) = @B.W, @B.V = @B.V( )

'' In parentheses the name is a call: the address of what it answers.
print @( F ) = @g, varptr( F ) = @g, @( N.R ) = @g, @( ( F ) ) = @g
