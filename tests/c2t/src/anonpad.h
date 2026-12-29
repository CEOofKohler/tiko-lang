/* anonpad.h -- records whose C layout is not what a plain list of their members gives.
   C, on SysV x86-64 and on Microsoft x64 alike:
     sizeof(anon_a) 16  offsetof d  12     (the inner struct is 8 bytes, aligned to 4)
     sizeof(anon_b) 12  offsetof y   8     (the inner struct starts at 4)
     sizeof(al_c)    8                     (aligned(8))
     sizeof(al_d)   16  offsetof v   8     (_Alignas(8) on the member)
   and two that a plain list does give: anon_ok and al_ok. */
struct anon_a { char a; struct { int b; char c; }; char d; };
struct anon_b { char t; struct { char x; int y; }; };
struct __attribute__((aligned(8))) al_c { int v; };
struct al_d { char c; _Alignas(8) int v; };

struct anon_ok {
    int n;
    struct {
        int x;
        int y;
    };
    char z;
};
struct al_ok {
    char   c;
    double d;
};
