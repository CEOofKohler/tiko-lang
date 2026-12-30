'' BLOAD of BSAVE's own format (first byte FE) into an image.
#include "fbgfx.bi"
#include "file.bi"
open cons for output as #9
screenres 32, 32, 32, , FB.GFX_NULL
const F = "gfx-bload-image.tmp"

'' A file holding n bytes: the image's own first bytes, then &h55.
sub Make( byval img as any ptr, byval have as integer, byval n as integer, byval wide as long = 0 )
    dim as ubyte b( 0 to n - 1 )
    for i as integer = 0 to n - 1
        b( i ) = iif( i < have, cptr( ubyte ptr, img )[i], &h55 )
    next
    if wide <> 0 then *cptr( long ptr, @b( 8 ) ) = wide
    bsave F, @b( 0 ), n
end sub

dim as any ptr img = imagecreate( 4, 4, 0, 32 )
dim as long size
imageinfo img, , , , , , size

Make img, size, size
print #9, "same size"; bload( F, img )

Make img, size, size + 4096
print #9, "longer than the image"; bload( F, img )

Make img, 32, size, 1000
print #9, "a wider header"; bload( F, img );
dim as long w, h
imageinfo img, w, h
print #9, " still"; w; h

'' A header of another pitch than an image's own would have the image forgotten, and the next
'' block read unchecked.
Make img, 32, size
dim as long hd( 0 to 7 ) = { 7, 1, 4, 4, 5, 0, 0, 0 }
bsave F, @hd( 0 ), 32
print #9, "another pitch"; bload( F, img );
Make img, size, size + 4096
print #9, " then"; bload( F, img )

'' A smaller picture, and after it one of the image's own size again.
dim as any ptr small = imagecreate( 1, 2, 0, 32 )
dim as long smallSize
imageinfo small, , , , , , smallSize
bsave F, small, smallSize
print #9, "smaller"; bload( F, img );
dim as any ptr whole = imagecreate( 4, 4, 0, 32 )
bsave F, whole, size
print #9, " whole again"; bload( F, img )

'' BSAVE to a .bmp of a header whose pitch is far wider than its picture: the file's row, no more.
dim as ubyte far_( 0 to 11231 )
dim as long ptr fh = cptr( long ptr, @far_( 0 ) )
fh[0] = 7 : fh[1] = 1 : fh[2] = 1 : fh[3] = 1 : fh[4] = 11200
print #9, "wide pitch bmp"; bsave( "gfx-bload-image.bmp", @far_( 0 ) ); filelen( "gfx-bload-image.bmp" )
kill "gfx-bload-image.bmp"
kill F
