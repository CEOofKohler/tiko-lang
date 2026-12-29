/* msabi.h -- functions that do NOT use the target's own calling convention. Off Windows,
   ms_abi is the Windows x64 convention; on Windows, sysv_abi is the System V one. tiko has a
   spelling for neither: each is refused on the target where it is the other one's. */
__attribute__((ms_abi))   int msabi_sum(int a, int b);
__attribute__((sysv_abi)) int sysv_sum(int a, int b);
typedef int (__attribute__((ms_abi)) *msabi_fn)(void *self, int n);
int plain_sum(int a, int b);
