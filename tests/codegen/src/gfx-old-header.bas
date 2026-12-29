'' A picture in QuickBASIC's form: one word with bytes per pixel, width and height, then the
'' pixels. As PUT's source and as a drawing target.
#include "fbgfx.bi"
open cons for output as #9
screenres 32, 32, 8, , FB.GFX_NULL

dim as ubyte p( 0 to 4095 )
*cptr( ulong ptr, @p( 0 ) ) = 1 or (4 shl 3) or (4 shl 16)
for i as long = 0 to 15
    p( 4 + i ) = 9
next

put ( 10, 10 ), @p( 0 ), pset
print #9, "put"; err; point( 9, 10 ); point( 10, 10 ); point( 13, 13 ); point( 14, 13 )

'' Its pixels, read as a new header's fields, say 64 by 32 at one byte, so a target read that way
'' would take a point far outside the picture.
dim as ubyte q( 0 to 4095 )
dim as long ptr l = cptr( long ptr, @q( 0 ) )
l[0] = 1 or (4 shl 3) or (4 shl 16)
l[1] = 1 : l[2] = 64 : l[3] = 32 : l[4] = 64
pset @q( 0 ), ( 40, 20 ), 5
pset @q( 0 ), ( 2, 1 ), 6
dim as long hits, at
for i as long = 4 to 4095
    if (q( i ) = 5) orelse (q( i ) = 6) then hits += 1 : at = i
next
print #9, "pset"; hits; at; point( 2, 1, @q( 0 ) )

'' No pixel size in the word: the screen's.
*cptr( ulong ptr, @p( 0 ) ) = (4 shl 3) or (4 shl 16)
put ( 20, 20 ), @p( 0 ), pset
print #9, "screen's"; err; point( 20, 20 ); point( 23, 23 )
