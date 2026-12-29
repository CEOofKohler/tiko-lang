'' DRAW "P" fills from the pen rounded to the nearest pixel. With "S2" a step is half a pixel, so
'' after "BM10,10 BR3" the pen is at 11.5, 10: the fill starts at 12, 10, right of the line.
#include "fbgfx.bi"
open cons for output as #9
screenres 100, 100, 8, , FB.GFX_NULL

function Painted( byval c as long ) as string
    if c = 2 then return "painted"
    return "not painted"
end function

line ( 11, 0 )-( 11, 99 ), 3
draw "S2 BM10,10 BR3 P2,3"
print #9, "right of the line: "; Painted( point( 50, 50 ) )
print #9, "left of the line: "; Painted( point( 5, 50 ) )

'' The same downwards, in an image: the pen is at 10, 11.5 and the fill starts below the line.
dim as any ptr img = imagecreate( 32, 32, 0, 8 )
line img, ( 0, 11 )-( 31, 11 ), 3
draw img, "S2 BM10,10 BD3 P2,3"
print #9, "below the line: "; Painted( point( 5, 20, img ) )
print #9, "above the line: "; Painted( point( 5, 5, img ) )

'' A pen that is already on a pixel fills from there, as before.
line img, ( 0, 0 )-( 31, 31 ), 0, bf
line img, ( 0, 11 )-( 31, 11 ), 3
draw img, "S4 BM10,10 P2,3"
print #9, "whole pen, above the line: "; Painted( point( 5, 5, img ) )
print #9, "whole pen, below the line: "; Painted( point( 5, 20, img ) )
imagedestroy img
