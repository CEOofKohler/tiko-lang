/* asmlabel.h -- declarations that link under their asm label. */
int asm_real(int v) __asm__("asm_linked");
extern int asm_var __asm__("asm_linked_var");
int asm_plain(int v);
