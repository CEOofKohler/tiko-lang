'' A signed C constant stays signed: it compares above -1, and it divides by a negative number to
'' a negative number, as it does in C.
#cinclude "tests/cimport/src/bigconst.h"
dim as integer s = -1
if s < BC_PLAIN then print "plain less" else print "plain not less"
if s < BC_LL then print "ll less" else print "ll not less"
if s < BC_SHIFT then print "shift less" else print "shift not less"
print "half"; BC_PLAIN \ -2
print "macro"; BC_HALF
