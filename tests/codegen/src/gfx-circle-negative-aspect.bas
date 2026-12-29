'' CIRCLE with a negative aspect draws the ellipse of its positive value: only an aspect of 0, or
'' imgNone, means the screen's own. Radius 40 with -0.5 is 40 wide each way and 20 high each way.
#include "fbgfx.bi"
open cons for output as #9
screenres 100, 100, 8, , FB.GFX_NULL

'' How many pixels of the outline are in rows y1 to y2.
function InRows( byval img as any ptr, byval y1 as long, byval y2 as long ) as long
    dim as long n = 0
    for y as long = y1 to y2
        for x as long = 0 to 99
            if point( x, y, img ) = 15 then n += 1
        next
    next
    return n
end function

function Drawn( byval n as long ) as string
    if n > 0 then return "drawn"
    return "empty"
end function

dim as any ptr imgNeg = imagecreate( 100, 100, 0, 8 ), imgPos = imagecreate( 100, 100, 0, 8 )
circle imgNeg, ( 50, 50 ), 40, 15, , , -0.5
circle imgPos, ( 50, 50 ), 40, 15, , , 0.5
print #9, "-0.5, rows 0 to 20: "; Drawn( InRows( imgNeg, 0, 20 ) )
print #9, "-0.5, rows 25 to 35: "; Drawn( InRows( imgNeg, 25, 35 ) )

dim as long differ = 0
for y as long = 0 to 99
    for x as long = 0 to 99
        if point( x, y, imgNeg ) <> point( x, y, imgPos ) then differ += 1
    next
next
print #9, "-0.5 and 0.5 differ in"; differ; " pixels"

'' 0 and no aspect are still the screen's own, 1.0 here: a circle that reaches row 10.
dim as any ptr imgZero = imagecreate( 100, 100, 0, 8 ), imgNone = imagecreate( 100, 100, 0, 8 )
circle imgZero, ( 50, 50 ), 40, 15, , , 0
circle imgNone, ( 50, 50 ), 40, 15
print #9, "0, rows 0 to 20: "; Drawn( InRows( imgZero, 0, 20 ) )
print #9, "none, rows 0 to 20: "; Drawn( InRows( imgNone, 0, 20 ) )
imagedestroy imgNone : imagedestroy imgZero : imagedestroy imgPos : imagedestroy imgNeg
