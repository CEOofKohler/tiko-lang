'' PAINT with a pattern: 8 x 8 pixels of the target's depth, and 0 for what a shorter one lacks.
#include "fbgfx.bi"
open cons for output as #9

'' A number with its own space in front: PRINT writes none before an unsigned one.
function Num( byval n as ulong ) as string
    return " " & n
end function

screenres 32, 32, 8, , FB.GFX_NULL

'' 8 bits a pixel, 64 bytes: pixel (x, y) of the tile is 8 * y + x + 16.
dim as string pat
for i as integer = 0 to 63 : pat &= chr( i + 16 ) : next
paint ( 5, 5 ), pat, 15
print #9, "8 bits"; Num( point( 0, 0 ) ); Num( point( 5, 5 ) ); Num( point( 20, 20 ) ); Num( point( 31, 31 ) ); "."

'' Half a pattern leaves rows 4 to 7 of the tile at 0, and an empty one all of it.
line ( 0, 0 )-( 31, 31 ), 1, bf
paint ( 5, 5 ), string( 32, 9 ), 15
print #9, "half"; Num( point( 5, 3 ) ); Num( point( 5, 4 ) ); Num( point( 5, 8 ) ); "."
dim as string none
paint ( 5, 5 ), none, 15
print #9, "empty"; Num( point( 5, 3 ) ); Num( point( 5, 8 ) ); "."
paint ( 5, 5 ), string( 64, 7 ) & string( 300, 8 ), 15
print #9, "long"; Num( point( 5, 0 ) ); Num( point( 31, 31 ) ); "."

'' 16 bits a pixel, 128 bytes, and 32 bits, 256.
dim as any ptr i16 = imagecreate( 16, 16, 0, 16 ), i32 = imagecreate( 16, 16, 0, 32 )
dim as string p16, p32
for i as integer = 0 to 63
    p16 &= mkshort( i * 100 )
    p32 &= mkl( i * 1000 )
next
paint i16, ( 3, 3 ), p16, &hFFFFFF
print #9, "16 bits"; Num( point( 10, 11, i16 ) ); Num( point( 15, 15, i16 ) ); "."
paint i32, ( 3, 3 ), p32, &hFFFFFF
print #9, "32 bits"; Num( point( 10, 11, i32 ) ); Num( point( 15, 15, i32 ) ); "."

'' Every PAINT is handed a temporary string, and there are 256 of those: the runtime says so on
'' stderr when they run out.
for i as integer = 1 to 300
    paint ( 5, 5 ), i and 7, 15
    paint ( 5, 5 ), string( 64, i and 7 ), 15
    paint ( 100, 100 ), string( 64, 3 ), 15        '' off the screen: nothing to do
next
print #9, "many"; Num( point( 5, 5 ) ); "."
