/* bigconst.h -- SIGNED C constants between 2^31 and 2^32 - 1.
   C gives an unsuffixed decimal literal the first of int, long, long long it fits:
   never an unsigned type (C11 6.4.4.1). The first four below are signed 64-bit values. */
#define BC_PLAIN 3000000000
#define BC_LL    3000000000LL
#define BC_SHIFT (1LL << 31)
#define BC_HALF  (BC_PLAIN / -2)        /* -1500000000 */
#define BC_UNS   3000000000U            /* unsigned in C: 'ull', as before */
#define BC_BELOW 2147483647             /* an int: bare */
#define BC_ABOVE 4294967296             /* tiko reads it signed already: bare */
#define BC_SMALL 5
