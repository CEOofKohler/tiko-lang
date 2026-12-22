'' Two declarations of one thing that differ in a calling convention only.
type TC as sub cdecl( )
type TS as sub stdcall( )
type TD as sub( )
declare sub f1( p as sub cdecl( ) )
sub f1( p as sub( ) ) : end sub
declare function f2( ) as sub cdecl( )
function f2( ) as sub( ) : return 0 : end function
declare sub f3( byval n as long, byref p as TC )
sub f3( byval n as long, byref p as TD ) : end sub
declare sub f4( p as sub stdcall( ) )
sub f4( p as sub( ) ) : end sub
type T extends object
    p as long
    static sp as sub cdecl( )
    declare sub m( p as TC )
    declare function r( ) as TC
    declare constructor( p as TC )
    declare constructor( )
    declare sub own( )
    declare virtual sub v( p as TC )
    declare virtual sub w( p as TS )
end type
dim shared T.sp as sub( )
sub T.m( p as TD ) : end sub
function T.r( ) as TD : return 0 : end function
constructor T( p as TD ) : end constructor
constructor T cdecl( ) : end constructor
sub T.own cdecl( ) : end sub
sub T.v( p as TC ) : end sub
sub T.w( p as TS ) : end sub
type U extends T
    declare sub v( p as TD ) override
    declare sub w( p as TD ) override
end type
sub U.v( p as TD ) : end sub
sub U.w( p as TD ) : end sub
extern e1 as sub cdecl( )
dim shared e1 as sub( )
extern e2 as TD
extern e2 as TC
extern e3( ) as TC
redim shared e3( 1 ) as TD
extern e4 as TS
dim shared e4 as TD
declare sub g1( )
sub g1 cdecl( ) : end sub
'' Alike on either target: a convention inside the procedure type's own list, and one inherited.
declare sub k1( p as sub( q as TC ) )
sub k1( p as sub( q as TD ) ) : end sub
extern k2 as function( ) as TC
dim shared k2 as function( ) as TD
declare sub k3 cdecl( p as TC )
sub k3( p as TC ) : end sub
declare sub k4( )
extern "c"
    sub k4( ) : end sub
end extern
