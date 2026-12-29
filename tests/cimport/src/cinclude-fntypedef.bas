'' A field that is a pointer to a typedef'd function type holds a function's address and is
'' called like any procedure pointer.
#cinclude "tests/cimport/src/fntypedef.h"
function twice cdecl( byval n as long ) as long
    return n * 2
end function
dim as ft_ops o
o.cb = @twice
o.n = 21
print o.cb( o.n )
print "finished"
