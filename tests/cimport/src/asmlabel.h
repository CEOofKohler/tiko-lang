/* asmlabel.h -- the name a C program links is the asm label, not the identifier:
   glibc declares strerror_r this way (__REDIRECT_NTH ... __xpg_strerror_r). */
int asm_real(int v) __asm__("asm_linked");
extern int asm_var __asm__("asm_linked_var");
int asm_mac(int v) __asm__("_asm_mac_linked");   /* as macOS's headers write one: with the '_' */
int asm_plain(int v);
