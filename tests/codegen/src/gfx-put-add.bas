'' PUT's ADD method: a saturated add of each channel, scaled by the multiplier, at every depth.
#include "fbgfx.bi"
open cons for output as #9
screenres 32, 32, 32, , FB.GFX_NULL

dim as any ptr img = imagecreate( 4, 4, rgba( 10, 20, 30, 255 ) )
pset img, ( 3, 3 ), rgba( 255, 0, 255, 255 )        '' the mask colour is not drawn

line ( 0, 0 )-( 31, 31 ), rgba( 1, 2, 3, 255 ), bf
put ( 4, 4 ), img, add
print #9, "add "; hex( point( 4, 4 ), 8 ); " "; hex( point( 7, 7 ), 8 ); " "; hex( point( 8, 8 ), 8 )
line ( 0, 0 )-( 31, 31 ), rgba( 1, 2, 3, 255 ), bf
put ( 4, 4 ), img, add, 128
print #9, "half "; hex( point( 4, 4 ), 8 )
line ( 0, 0 )-( 31, 31 ), rgba( 250, 250, 250, 255 ), bf
put ( 4, 4 ), img, add, 255
print #9, "capped "; hex( point( 4, 4 ), 8 )

'' 16 bits a pixel: red at half strength, then at full strength over that.
dim as any ptr d16 = imagecreate( 4, 4, 0, 16 ), s16 = imagecreate( 3, 3, 0, 16 )
line s16, ( 0, 0 )-( 2, 2 ), rgb( 255, 0, 0 ), bf
put d16, ( 0, 0 ), s16, add, 128
print #9, "16 bits "; hex( point( 2, 2, d16 ), 4 ); " "; hex( point( 3, 3, d16 ), 4 );
put d16, ( 0, 0 ), s16, add
print #9, " "; hex( point( 2, 2, d16 ), 4 )

'' 8 bits a pixel: an index has no channels to add, and the two are ORed.
dim as any ptr d8 = imagecreate( 4, 4, 12, 8 ), s8 = imagecreate( 3, 3, 10, 8 )
put d8, ( 0, 0 ), s8, add
print #9, "8 bits "; hex( point( 2, 2, d8 ), 2 ); " "; hex( point( 3, 3, d8 ), 2 )
