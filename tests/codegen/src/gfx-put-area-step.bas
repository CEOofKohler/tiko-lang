'' PUT's source area with STEP: '(2,2)-step(3,3)' is the 4 x 4 pixels from (2,2) to (5,5).
#include "fbgfx.bi"
open cons for output as #9
screenres 32, 32, 32, , FB.GFX_NULL

dim as any ptr img = imagecreate( 8, 8 )
for y as integer = 0 to 7
    for x as integer = 0 to 7
        pset img, ( x, y ), rgba( x, y, 0, 255 )
    next
next

sub Corners( byref what as string )
    print #9, what; " "; hex( point( 0, 0 ), 8 ); " "; hex( point( 3, 3 ), 8 ); " "; hex( point( 4, 4 ), 8 )
    line ( 0, 0 )-( 31, 31 ), rgba( 9, 9, 9, 255 ), bf
end sub

line ( 0, 0 )-( 31, 31 ), rgba( 9, 9, 9, 255 ), bf
put ( 0, 0 ), img, ( 2, 2 )-step( 3, 3 ), pset
Corners( "step" )
put ( 0, 0 ), img, ( 2, 2 )-( 5, 5 ), pset
Corners( "corners" )
put ( 0, 0 ), img, ( 5, 5 )-step( -3, -3 ), pset
Corners( "backwards" )
put ( 0, 0 ), img, ( 4, 4 )-step( 9, 9 ), pset
Corners( "past the end" )
put ( 0, 0 ), img, pset
Corners( "whole" )
