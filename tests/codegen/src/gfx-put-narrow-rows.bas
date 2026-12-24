'' PUT with PRESET, AND, OR and XOR draws every pixel of a row whose bytes are no multiple of 4.
#include "fbgfx.bi"
open cons for output as #9
screenres 32, 32, 8, , FB.GFX_NULL

'' The pixels x1 to x2 of row y, in the target or on the screen.
function Row( byval y as integer, byval x1 as integer, byval x2 as integer, byval target as any ptr = 0 ) as string
    dim as string r
    for x as integer = x1 to x2
        if target = 0 then r &= " " & point( x, y ) else r &= " " & point( x, y, target )
    next
    return r
end function

'' 7 x 2 pixels of 10 over 12, with one pixel of the background on each side.
line ( 0, 0 )-( 31, 31 ), 12, bf
dim as any ptr seven = imagecreate( 7, 2, 10 )
put ( 1, 0 ), seven, preset
print #9, "preset"; Row( 0, 0, 8 ); " |"; Row( 1, 0, 8 )
put ( 1, 4 ), seven, and
print #9, "and"; Row( 5, 0, 8 )
put ( 1, 8 ), seven, or
print #9, "or"; Row( 9, 0, 8 )
put ( 1, 12 ), seven
print #9, "xor"; Row( 13, 0, 8 )

'' Narrower than one dword, and an image cut to such a width by the screen's edge.
dim as any ptr three = imagecreate( 3, 1, 10 )
put ( 1, 16 ), three
print #9, "three"; Row( 16, 0, 4 )
dim as any ptr eight = imagecreate( 8, 1, 10 )
put ( 30, 20 ), eight
print #9, "right edge"; Row( 20, 28, 31 )
put ( -5, 24 ), eight
print #9, "left edge"; Row( 24, 0, 4 )

'' 16 bits a pixel: an odd width leaves one pixel after the dwords.
dim as any ptr wide = imagecreate( 6, 1, 0, 16 )
dim as any ptr odd = imagecreate( 3, 1, &hFFFFFF, 16 )
put wide, ( 1, 0 ), odd, or
print #9, "16 bits"; Row( 0, 0, 4, wide )
