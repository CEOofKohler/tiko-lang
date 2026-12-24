/* macros that are a list, one that only names one, and values beside them */
#define LM_VERSION 3,10,349,7
#define LM_PRODUCT LM_VERSION
#define LM_ID 5
#define LM_PAIR (3, 4)
typedef struct { int x, y; } LmPoint;
#define LM_POINT ((LmPoint){ 1, 2 })
#define LM_BARE (LmPoint){ 3, 4 }
int lm_call(int id);
#define LM_ALIAS lm_call
