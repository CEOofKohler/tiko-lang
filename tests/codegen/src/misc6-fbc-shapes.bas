'' Five shapes fbc 1.10.1 compiles, each with its output measured there.

'' 'type<T>.x' is a member of T's default construction, inside a WITH block too.
type T
    x as long = 5
    declare function M( ) as long
end type
function T.M( ) as long : return x + 1 : end function
type W : x as long = 9 : end type
dim ww as W
print type<T>.x
print type<T>.M( )
with ww
    print type<T>.x
end with

'' A dynamic-array field through a function's pointer result is a target, not a call.
'' fbc evaluates the right side first, then the function, then the index.
type DA
    f( any ) as long
    g as long
end type
dim shared x1 as DA
dim shared x2 as DA
dim shared pp as DA ptr
function I( byval v as long = 1 ) as long : print "I"; v; : return v : end function
function Im( byval v as long = 1 ) as long : print "Im"; v; : pp = @x2 : return v + 40 : end function
function Pf( ) as DA ptr : print "Pf"; : return pp : end function
redim x1.f( 0 to 3 )
redim x2.f( 0 to 3 )
pp = @x1
Pf( )->f( 1 ) = 41
print
print x1.f( 1 ); x2.f( 1 )
x1.f( 1 ) = 0
Pf( )->f( I( ) ) = Im( )
print
print x1.f( 1 ); x2.f( 1 )

'' '@b.R' over a BYREF method is the address of its answer, a 'long ptr': no warning.
type Btn
    x as long = 5
    declare function R( ) byref as long
end type
function Btn.R( ) byref as long
    return x
end function
dim as Btn b
dim as long ptr lp = @b.R
print *lp

'' BITSET over a UINTEGER is UINTEGER: no sign space.
dim u as uinteger = 0
print "<"; bitset( u, 1 ); ">"
print "<"; bitreset( u + 6, 1 ); ">"
dim l as long = 0
print "<"; bitset( l, 1 ); ">"
