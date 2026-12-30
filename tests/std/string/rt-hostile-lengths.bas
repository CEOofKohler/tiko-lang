'' The runtime's bounds: format, mid( ) = on a bare wstring ptr, and names that hold a NUL.
#include "string.bi"
dim as string m = format( 1, string( 310, "#" ) & "e+0" )
print "exponent: "; m
m = format( 1.5, "0." & string( 400, "0" ) )
print "places:"; len( m ); " "; left( m, 6 )

dim as wstring * 16 w = "abcdef"
dim as wstring ptr p = @w
mid( *p, 5 ) = wstr( "WXYZ" )
print "mid: "; str( w )
mid( *p, 9 ) = wstr( "Q" )
print "mid past the end: "; str( w )

dim as string keep = "tests/std/string/rthostile.tmp"
open keep for output as #1 : print #1, "x" : close #1
dim as string cut = keep & chr( 0 ) & ".log"
print "kill:"; kill( cut ) <> 0
print "open:"; open( cut for input as #1 ) <> 0
print "dir: ["; dir( cut ); "]"
print "mkdir:"; mkdir( "tests/std/string/rthostiledir" & chr( 0 ) & "x" ) <> 0
print "chdir:"; chdir( "tests" & chr( 0 ) & "x" ) <> 0
print "shell:"; shell( "exit 0" & chr( 0 ) & " x" )
print "left there: "; dir( keep )
kill keep
