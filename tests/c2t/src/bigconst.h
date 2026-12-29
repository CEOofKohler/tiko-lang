/* bigconst.h -- signed C constants between 2^31 and 2^32 - 1. */
#define BC_PLAIN 3000000000
#define BC_LL    3000000000LL
#define BC_SHIFT (1LL << 31)
#define BC_HALF  (3000000000 / -2)
#define BC_SMALL 5
