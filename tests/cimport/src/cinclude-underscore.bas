'' The record keeps its middle member, renamed '__', at C's offsets, and the declaration with a
'' parameter named '_' does not break the binding.
#cinclude "tests/cimport/src/underscore.h"
dim as under_rec r
r.a = 1
r.__ = 2
r.b = 3
if (sizeof( under_rec ) = 12) andalso (offsetof( under_rec, b ) = 8) then print "layout ok"
print "sum"; __ + r.a + r.__ + r.b
