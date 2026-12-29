/* underscore.h -- C names that are exactly '_'. In C: sizeof(struct under_rec) == 12,
   offsetof(struct under_rec, b) == 8. */
struct under_rec { int a; int _; int b; };
int under_sum(int _, int n);
#define _ 7
