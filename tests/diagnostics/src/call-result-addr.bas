'' The address of a call's BY VALUE result: fbc's error 24 on every line marked so.
type B
    x as long
    declare function F( ) as long
    declare function F1( a as long ) as long
    declare function F1( a as string ) byref as long
    declare function R( ) byref as long
    declare function U( ) as B
    declare static function SF( ) as long
end type
function B.F( ) as long : return x : end function
function B.F1( a as long ) as long : return x : end function
function B.F1( a as string ) byref as long : return x : end function
function B.R( ) byref as long : return x : end function
function B.U( ) as B : return this : end function
function B.SF( ) as long : return 1 : end function
function GF( ) as long : return 1 : end function
function GR( ) byref as long : static q as long : return q : end function

dim o as B, op as B ptr = @o
var a1 = @o.F( )                    '' 24
var a2 = @op->F( )                  '' 24
var a3 = @o.F1( 1 )                 '' 24
var a4 = @o.SF( )                   '' 24
var a5 = @o.U( )                    '' 24
var a6 = @(o.F( ))                  '' 24
var a7 = @(GF( ))                   '' 24
var a8 = varptr( o.F( ) )           '' 24
var a9 = varptr( GF( ) )            '' 24
var a10 = procptr( o.F( ) )         '' 24
with o
    var a11 = @.F( )                '' 24
    var b0 = @.R( )
end with
dim as long ptr b1 = @o.R( ), b2 = @o.R, b3 = @o.F1( "" ), b4 = @(GR( )), b5 = varptr( o.R( ) )
dim as function( ) as long c1 = @GF( ), c2 = procptr( GF( ) ), c3 = @B.SF( )
var c4 = @B.R
