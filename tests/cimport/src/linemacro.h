/* linemacro.h -- macros whose value depends on where, or when, they are used */
#define LM_HERE  __LINE__
#define LM_NEXT  __COUNTER__
#define LM_YEAR  ((__DATE__[7] - '0') * 1000)
#define LM_BELOW (LM_HERE + 1)          /* made of one that is */
#define LM_FIXED 7
