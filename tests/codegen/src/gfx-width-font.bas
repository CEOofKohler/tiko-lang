'' WIDTH on a graphics screen chooses the 8x8, 8x14 or 8x16 font, and clears the screen.
#include "fbgfx.bi"
open cons for output as #9

'' A number with its own space in front: PRINT writes none before an unsigned one.
function Num( byval n as ulong ) as string
    return " " & n
end function

sub Size( byref what as string )
    dim as long s = width( )
    print #9, what; Num( loword( s ) ); Num( hiword( s ) ); "."
end sub

screen 12, , , FB.GFX_NULL
Size( "screen 12" )
print chr( 219 );
print #9, "8x16"; Num( point( 7, 15 ) ); Num( point( 0, 16 ) ); "."

width 80, 60
Size( "width 80, 60" )
print #9, "cleared"; Num( point( 7, 15 ) ); Num( point( 0, 0 ) ); Num( csrlin( ) ); "."
print chr( 219 );
print #9, "8x8"; Num( point( 7, 7 ) ); Num( point( 0, 8 ) ); Num( screen( 1, 1 ) ); "."
locate 60, 80
print chr( 219 );
print #9, "last cell"; Num( point( 639, 479 ) ); Num( point( 632, 472 ) ); Num( point( 631, 479 ) ); Num( screen( 60, 80 ) ); "."
draw string ( 0, 100 ), chr( 219 )
print #9, "draw string"; Num( point( 0, 107 ) ); Num( point( 0, 108 ) ); "."

'' 640 \ 100 is no width a font has, nor is 640 \ 40: nothing changes, the picture included.
width 100, 60
Size( "width 100, 60" )
width 40
Size( "width 40" )
print #9, "kept"; Num( point( 639, 479 ) ); "."

'' The clear is in the background colour, and a VIEW and a VIEW PRINT are over.
screen 9, , , FB.GFX_NULL
Size( "screen 9" )
view print 3 to 5
view ( 10, 10 )-( 20, 20 )
line ( 0, 0 )-( 9, 9 ), 4, bf
width 80, 43
Size( "width 80, 43" )
pset ( 1, 1 ), 7
print #9, "view"; Num( point( 1, 1 ) ); Num( point( 11, 11 ) ); Num( csrlin( ) ); "."
locate 43, 1
print "x";
print #9, "view print"; Num( screen( 43, 1 ) ); Num( csrlin( ) ); "."

screenres 320, 200, 8, , FB.GFX_NULL
color 4, 1
width 40, 12
Size( "width 40, 12" )
print #9, "background"; Num( point( 319, 199 ) ); "."
