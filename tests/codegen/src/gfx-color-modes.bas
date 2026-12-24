'' COLOR in the SCREEN modes where its arguments are not two indices, and the colour a screen
'' draws in before any COLOR.
#include "fbgfx.bi"
open cons for output as #9

'' A number with its own space in front: PRINT writes none before an unsigned one.
function Num( byval n as ulong ) as string
    return " " & n
end function

sub Entry( byval i as integer )
    dim as long r, g, b
    palette get i, r, g, b
    print #9, " "; hex( r, 2 ); hex( g, 2 ); hex( b, 2 );
end sub

'' 9: the second argument is palette entry 0, from 64 registers. The background index stays 0.
screen 9, , , FB.GFX_NULL
color 14, 1
cls
pset ( 5, 5 )
print #9, "screen 9"; Num( point( 0, 0 ) ); Num( point( 5, 5 ) );
Entry( 0 )
print #9,
color , 20
print #9, "screen 9, background only"; Num( point( 5, 5 ) );
Entry( 0 )
print #9,

'' 7: the same, from 16.
screen 7, , , FB.GFX_NULL
color 5, 4
print #9, "screen 7";
Entry( 0 )
print #9,

'' 1: the first argument is palette entry 0, the second one of the four CGA palettes.
screen 1, , , FB.GFX_NULL
pset ( 5, 5 )
print #9, "screen 1"; Num( point( 5, 5 ) ); "."
color 1, 0
pset ( 6, 6 )
print #9, "color 1, 0"; Num( point( 6, 6 ) );
for i as integer = 0 to 3 : Entry( i ) : next
print #9,
color , 1
print #9, "color , 1";
for i as integer = 0 to 3 : Entry( i ) : next
print #9,
color 4, 2
print #9, "color 4, 2";
for i as integer = 0 to 3 : Entry( i ) : next
print #9,
color 0, 3
print #9, "color 0, 3";
for i as integer = 0 to 3 : Entry( i ) : next
print #9,

'' 2 has two colours, so it draws in 1.
screen 2, , , FB.GFX_NULL
pset ( 5, 5 )
print #9, "screen 2"; Num( point( 5, 5 ) ); "."

'' 12 and up: two indices.
screen 12, , , FB.GFX_NULL
pset ( 5, 5 )
print #9, "screen 12"; Num( point( 5, 5 ) );
color 4, 1
cls
pset ( 5, 5 )
print #9, Num( point( 0, 0 ) ); Num( point( 5, 5 ) ); "."
