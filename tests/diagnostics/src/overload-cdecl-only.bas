declare sub F overload( )
declare sub F cdecl( )
declare sub G overload( a as integer )
declare sub G stdcall( a as integer )
type T
    x as integer
    declare sub M( )
    declare sub M cdecl( )
end type
declare sub K overload( )
declare sub K cdecl( a as integer )
