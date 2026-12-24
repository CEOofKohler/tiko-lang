'' COLOR's pair is what a drawing into an IMAGE defaults to as well.
#include "fbgfx.bi"
open cons for output as #9
screenres 32, 32, 32, , FB.GFX_NULL

dim as any ptr img = imagecreate( 16, 16, rgba( 0, 0, 0, 255 ) )
pset img, ( 1, 1 )
print #9, "before COLOR "; hex( point( 1, 1, img ), 8 )

color rgba( 10, 20, 30, 255 ), rgba( 40, 50, 60, 255 )
pset img, ( 2, 2 )
preset img, ( 3, 3 )
line img, ( 0, 8 )-( 15, 8 )
print #9, "pset, preset, line "; hex( point( 2, 2, img ), 8 ); " "; hex( point( 3, 3, img ), 8 );
print #9, " "; hex( point( 9, 8, img ), 8 )

'' An image made after the COLOR, and a colour written.
dim as any ptr late = imagecreate( 8, 8, rgba( 0, 0, 0, 255 ) )
pset late, ( 2, 2 )
pset late, ( 3, 3 ), rgba( 1, 2, 3, 255 )
print #9, "late image "; hex( point( 2, 2, late ), 8 ); " "; hex( point( 3, 3, late ), 8 )

'' DRAW's "C" is a COLOR too, wherever it draws, and stays.
draw img, "C" & rgba( 7, 8, 9, 255 )
draw img, "BM0,0 R4"
pset late, ( 4, 4 )
pset ( 5, 5 )
print #9, "after DRAW C "; hex( point( 2, 0, img ), 8 ); " "; hex( point( 4, 4, late ), 8 );
print #9, " "; hex( point( 5, 5 ), 8 )

'' An image of another depth does not take the screen's number for a colour of its own.
dim as any ptr i8 = imagecreate( 8, 8, 0, 8 )
pset i8, ( 2, 2 )
print #9, "8-bit image "; point( 2, 2, i8 ); "."

screenres 32, 32, 8, , FB.GFX_NULL
dim as any ptr pal = imagecreate( 8, 8, 0 )
color 4
pset pal, ( 2, 2 )
print #9, "8-bit screen "; point( 2, 2, pal ); "."
