'' CIRCLE's radius is in the units of the WINDOW, and its aspect, when none is written, is the
'' SCREEN mode's: 320 x 200 pixels are taller than wide on a 4:3 monitor.
#include "fbgfx.bi"
open cons for output as #9

'' The columns and the rows the colour 15 reaches, on the screen or in an image of w x h.
sub Extent( byref what as string, byval w as integer, byval h as integer, byval img as any ptr = 0 )
    dim as integer x1 = w, x2 = -1, y1 = h, y2 = -1
    for y as integer = 0 to h - 1
        for x as integer = 0 to w - 1
            dim as integer c
            if img = 0 then c = point( x, y ) else c = point( x, y, img )
            if c = 15 then
                if x < x1 then x1 = x
                if x > x2 then x2 = x
                if y < y1 then y1 = y
                if y > y2 then y2 = y
            end if
        next
    next
    print #9, what; x1; x2; y1; y2
end sub

screenres 100, 100, 8, , FB.GFX_NULL
window screen ( 0, 0 )-( 10, 10 )
circle ( 5, 5 ), 3, 15
window
Extent( "window", 100, 100 )

cls
view ( 20, 20 )-( 69, 69 )
window ( 0, 0 )-( 10, 10 )
circle ( 5, 5 ), 2, 15
window
view
Extent( "window in a view", 100, 100 )

cls
circle ( 50, 50 ), 20, 15
Extent( "screenres", 100, 100 )

screen 13, , , FB.GFX_NULL
circle ( 160, 100 ), 60, 15
Extent( "screen 13", 320, 200 )
cls
circle ( 160, 100 ), 60, 15, , , 1.0
Extent( "screen 13, aspect 1", 320, 200 )
dim as any ptr img = imagecreate( 49, 49, 0 )
circle img, ( 24, 24 ), 12, 15
Extent( "screen 13, an image", 49, 49, img )

screen 8, , , FB.GFX_NULL
circle ( 320, 100 ), 60, 15
Extent( "screen 8", 640, 200 )

screen 18, , , FB.GFX_NULL
circle ( 320, 240 ), 60, 15
Extent( "screen 18", 640, 480 )
