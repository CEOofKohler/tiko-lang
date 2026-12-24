'' PUT is clipped to the current VIEW, and GET refuses an area that is not wholly inside it.
#include "fbgfx.bi"
open cons for output as #9
screenres 64, 64, 32, , FB.GFX_NULL

'' Each pixel of the image is its own coordinates, so what is drawn shows which part was taken.
dim as any ptr img = imagecreate( 16, 16 )
for y as integer = 0 to 15
    for x as integer = 0 to 15
        pset img, ( x, y ), rgba( x, y, 0, 255 )
    next
next

function P( byval x as integer, byval y as integer ) as string
    return " " & hex( point( x, y ), 8 )
end function

line ( 0, 0 )-( 63, 63 ), rgba( 99, 99, 99, 255 ), bf
view ( 8, 8 )-( 23, 23 )
put ( 12, 12 ), img, pset                          '' 20 to 35 on the screen, 20 to 23 in the view
put ( -12, -12 ), img, pset                        '' -4 to 11, and 8 to 11
view
print #9, "right"; P( 20, 20 ); P( 23, 23 ); P( 24, 23 ); P( 23, 24 )
print #9, "left"; P( 8, 8 ); P( 11, 11 ); P( 7, 8 ); P( 12, 12 )
put ( 60, -14 ), img, pset                         '' no view: the screen's own edges
print #9, "screen"; P( 60, 0 ); P( 63, 1 ); P( 59, 0 ); P( 60, 2 )

'' GET, into a buffer whose first LONG is not 0 once it holds an image.
dim as ulong buf( 0 to 63 )
dim as long e
view ( 8, 8 )-( 23, 23 )
get ( 12, 12 )-( 15, 15 ), buf( 0 )
print #9, "get inside "; iif( buf( 0 ) <> 0, "done", "refused" )
buf( 0 ) = 0
get ( 13, 13 )-( 16, 16 ), buf( 0 )
e = err
print #9, "get past the view "; iif( buf( 0 ) <> 0, "done", "refused" ); e
view
get ( 61, 61 )-( 64, 64 ), buf( 0 )
e = err
print #9, "get past the screen "; iif( buf( 0 ) <> 0, "done", "refused" ); e
get img, ( -1, 0 )-( 2, 3 ), buf( 0 )
e = err
print #9, "get past an image "; iif( buf( 0 ) <> 0, "done", "refused" ); e
get img, ( 12, 12 )-( 15, 15 ), buf( 0 )
print #9, "get an image's corner "; iif( buf( 0 ) <> 0, "done", "refused" )
