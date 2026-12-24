'' A stray Latin-1 byte in an ENCODING "utf8" file is a '?', and the reading goes on after it. The
'' &hE0 is taken for the first of three bytes, as in fbc, so it takes " e" with it.
const NAME_ = "encod-utf8-bad-byte.txt"

sub Fill( byref bytes as string )
    open NAME_ for output as #1
    print #1, chr( &hEF, &hBB, &hBF ); bytes;
    close #1
end sub

dim as string l
Fill( "citt" & chr( &hE0 ) & " e mare" & chr( 10 ) & "fine" & chr( 10 ) )

open NAME_ for input encoding "utf8" as #1
do until eof( 1 )
    line input #1, l
    print "line [" & l & "]"
loop
close #1

open NAME_ for input encoding "utf8" as #1
print "input$ [" & input( 9, #1 ) & "]"
close #1

dim as wstring * 32 w
open NAME_ for input encoding "utf8" as #1
line input #1, w
close #1
print "wide [" & str( w ) & "]"; len( w )

'' What is well formed reads as before: two bytes that fit a narrow string, and three that do not.
Fill( "caff" & chr( &hC3, &hA8 ) & " 5" & chr( &hE2, &h82, &hAC ) & chr( 10 ) )
open NAME_ for input encoding "utf8" as #1
line input #1, l
close #1
print "good"; len( l ); clng( asc( l, 5 ) ); " ["; mid( l, 6 ); "]"

kill NAME_
