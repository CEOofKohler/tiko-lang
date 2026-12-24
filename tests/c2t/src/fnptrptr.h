/* fnptrptr.h -- a pointer to a function pointer, beside the function pointer itself. */
struct fp_table {
    int  (**ops)(int);
    void (**done)(void);
    int  (*one)(int);
};
