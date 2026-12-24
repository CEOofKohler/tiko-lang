' a cast inside a constant expression narrows wherever the expression stands
type Small as ubyte
type Tiny as byte
type Code as long
const E = cast( long, &h80004005 )
const F = cast( Code, &h80004005 )
print "E \ 2 "; E \ 2
print "E mod "; E mod 65536
print "F \ 2 "; F \ 2
print "byte "; cast( byte, 300 ) \ 2
print "typedef "; cast( Small, 300 ) \ 2
print "ulong "; cast( ulong, -1 ) \ 2

dim as integer hr = E
select case hr
case E    : print "range match"
case else : print "range other"
end select
select case as const hr
case F    : print "const match"
case else : print "const other"
end select
dim as long lv = 44
select case lv
case cast( Small, 300 ) : print "small match"
case else               : print "small other"
end select

print "down";
for i as integer = 3 to 1 step cast( byte, 255 )
    print i;
next
print
print "typedef down";
for i as integer = 3 to 1 step cast( Tiny, 255 )
    print i;
next
print
print "up";
for i as integer = 1 to 5 step cast( Small, 258 )
    print i;
next
print

const Text = str( cast( Small, 300 ) )
print "Text "; Text
const Letter = chr( cast( Small, 321 ) )
print "Letter "; Letter

when cast( Small, 300 ) = 44
    print "when 44"
else
    print "when 300"
end when
