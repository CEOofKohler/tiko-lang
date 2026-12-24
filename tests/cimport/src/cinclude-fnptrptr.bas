'' A C table of function pointers, filled and called through.
#cinclude "tests/cimport/src/fnptrptr.h"
function twice cdecl( byval n as long ) as long
    return n * 2
end function
function thrice cdecl( byval n as long ) as long
    return n * 3
end function
sub finished cdecl( )
    print "finished"
end sub
dim as function cdecl( byval n as long ) as long fns( 0 to 1 ) = { @twice, @thrice }
dim as sub cdecl( ) last = @finished
dim as Table t
t.ops = @fns( 0 )
t.done = @last
t.one = @thrice
print t.ops[0]( 21 ); t.ops[1]( 21 ); t.one( 1 )
last = t.done[0]
last( )
