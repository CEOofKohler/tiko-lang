'' PUT ..., ALPHA, n into a 16-bit image blends each channel between the picture and the source:
'' 255 draws the source's pixels, 0 draws nothing, and the transparent colour is skipped.
#include "fbgfx.bi"
open cons for output as #9
screenres 32, 32, 8, , FB.GFX_NULL

'' Three red pixels (F800) and one of the transparent colour, over blue with some green (00FF).
'' The row below the one drawn on must stay as it was.
function Blend16( byval n as long ) as string
    dim as any ptr src = imagecreate( 4, 1, 0, 16 ), dst = imagecreate( 6, 2, 0, 16 )
    line src, ( 0, 0 )-( 3, 0 ), rgb( 255, 0, 0 )
    pset src, ( 2, 0 ), rgb( 255, 0, 255 )
    line dst, ( 0, 0 )-( 5, 1 ), rgb( 0, 28, 255 ), bf
    put dst, ( 1, 0 ), src, alpha, n
    dim as string r
    for x as integer = 0 to 5
        r &= " " & hex( point( x, 0, dst ), 4 )
    next
    r &= " | " & hex( point( 1, 1, dst ), 4 )
    imagedestroy dst : imagedestroy src
    return r
end function

print #9, "255:"; Blend16( 255 )
print #9, "0:"; Blend16( 0 )
print #9, "128:"; Blend16( 128 )
print #9, "64:"; Blend16( 64 )
print #9, "1:"; Blend16( 1 )
print #9, "248:"; Blend16( 248 )

'' 32 bits a pixel: 0 draws nothing there either, and 255 is the source.
dim as any ptr s32 = imagecreate( 2, 1, 0, 32 ), d32 = imagecreate( 2, 1, 0, 32 )
line s32, ( 0, 0 )-( 1, 0 ), rgb( 255, 0, 0 )
line d32, ( 0, 0 )-( 1, 0 ), rgb( 0, 0, 255 )
put d32, ( 0, 0 ), s32, alpha, 0
print #9, "32 bits: "; hex( point( 0, 0, d32 ), 8 );
put d32, ( 0, 0 ), s32, alpha, 255
print #9, " "; hex( point( 0, 0, d32 ), 8 )
imagedestroy d32 : imagedestroy s32
