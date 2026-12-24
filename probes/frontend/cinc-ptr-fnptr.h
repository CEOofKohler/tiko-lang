typedef struct Table {
    int (**ops)(int);
    int count;
} Table;
