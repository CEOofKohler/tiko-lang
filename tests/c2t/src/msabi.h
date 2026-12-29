/* msabi.h -- functions that do not use the target's own calling convention. */
__attribute__((ms_abi))   int msabi_sum(int a, int b);
__attribute__((sysv_abi)) int sysv_sum(int a, int b);
int plain_sum(int a, int b);
