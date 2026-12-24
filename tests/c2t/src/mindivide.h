/* mindivide.h -- conditions on the one quotient that does not fit in 64 bits. */
int md_first(void);
#if (-9223372036854775807LL - 1) / -1 == 0
#define MD_DIV 1
#endif
#if (-9223372036854775807LL - 1) % -1 == 0
#define MD_MOD 1
#endif
int md_last(void);
