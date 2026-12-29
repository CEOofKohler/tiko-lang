/* linemacro.h -- macros whose value depends on where they are used */
#define LM_HERE  __LINE__
#define LM_BELOW (LM_HERE + 1)
#define LM_FIXED 7
