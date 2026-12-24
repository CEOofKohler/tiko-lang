'' PUT's ADD method, an 8-bit mask with ALPHA over a 32-bit target, and a source area with STEP.
#include once "fbgfx.bi"

open cons for output as #1
screenres 32, 32, 32, , fb.GFX_NULL

dim as any ptr img = imagecreate( 4, 4, rgba( 10, 20, 30, 255 ) )
line (0, 0)-(31, 31), rgba( 1, 2, 3, 255 ), bf
dim as ulong before = point( 5, 5 )
put (4, 4), img, add, 255
dim as ulong after = point( 5, 5 )
print #1, "add "; iif( after = before, "nothing drawn", "drawn" )

dim as any ptr mask = imagecreate( 4, 4, 128, 8 )
line (0, 0)-(31, 31), rgba( 1, 2, 3, 255 ), bf
put (4, 4), mask, alpha
print #1, "mask "; hex( point( 5, 5 ), 8 )

dim as any ptr a = imagecreate( 8, 8, rgba( 0, 0, 0, 255 ) )
for y as integer = 0 to 7
    for x as integer = 0 to 7
        pset a, (x, y), rgba( x, y, 0, 255 )
    next
next
line (0, 0)-(31, 31), rgba( 9, 9, 9, 255 ), bf
put (0, 0), a, (2, 2)-step(3, 3), pset
print #1, "area "; hex( point( 0, 0 ), 8 ); " "; hex( point( 3, 3 ), 8 ); " "; hex( point( 4, 4 ), 8 )
