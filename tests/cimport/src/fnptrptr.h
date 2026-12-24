/* pointers to function pointers */
typedef struct Table {
    int  (**ops)(int);
    void (**done)(void);
    int *(**find)(const char *);
    int  (*one)(int);
    int count;
} Table;
typedef int (*step_fn)(int);
int  run_steps(int (*steps[])(int), step_fn *more, int n);
void set_done(void (**slot)(void));
int  (**table_of(int id))(int);
