/* enumfixed.h -- enums over a typedef: its sign is the type's at the end of it. */
typedef unsigned char ef_u8;
typedef signed char   ef_s8;
enum ef_level  : ef_u8 { EF_LOW = 1, EF_HIGH = 200 };
enum ef_offset : ef_s8 { EF_BACK = -56, EF_ON = 56 };
