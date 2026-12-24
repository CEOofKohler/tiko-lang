declare function ff( byval s as zstring ptr ) as long
val "1" : valint "2" & "3" : vallng "4" : valuint "5" : valulng "6"
print ff( 0 );
ff byval 0
ff( byval 0 )
const A = "stmt-builtin-call-a.tmp", B = "stmt-builtin-call-b.tmp"
open A for output as #1 : print #1, "text" : close #1
name( A, B )
print len( dir( A ) ); len( dir( B ) )
name( B, "" & A ) : name A as B : name A & "x", B & "x"
print len( dir( A ) ); len( dir( B ) )
kill B
type fp as function( byval as long ) as long
function dbl( byval v as long ) as long : print "dbl"; v : return v * 2 : end function
function g( byval v as long ) as fp : return @dbl : end function
g( 1 )( 2 )
function ff( byval s as zstring ptr ) as long : print "ff"; s : return 1 : end function
type z5 as zstring * 5
type s5 as string * 5
print len( z5 ); sizeof( z5 ); len( s5 )
