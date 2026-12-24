'' Everything enumnested.h's records declare inside them, used at module level.
#cinclude "tests/cimport/src/enumnested.h"
dim as long total = SHAPE_BOX + PAINT_SOLID + INNER_ON + DEEP_ONE + NAMELESS_ONE
dim as Shape s
s.kind = SHAPE_BALL
s.coat = PAINT_SOLID
dim as Paint p = s.coat
dim as Again a
a.coat = p
