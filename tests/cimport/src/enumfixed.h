/* enums whose underlying type is written, through a typedef or not */
typedef unsigned char u8_t;
typedef signed char   s8_t;
typedef unsigned int  u32_t;
typedef u32_t         flags_t;
enum Level  : u8_t          { LEVEL_LOW = 1, LEVEL_HIGH = 200 };
enum Flags  : flags_t       { FLAG_NONE = 0, FLAG_TOP = 0x80000000u };
enum Offset : s8_t          { OFFSET_BACK = -56, OFFSET_ON = 56 };
enum Direct : unsigned char { DIRECT_HIGH = 200 };
