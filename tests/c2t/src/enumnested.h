/* enumnested.h -- enums declared inside records: file scope in C, their constants too. */
struct en_shape {
    enum { EN_BOX = 3, EN_BALL = 4 } kind;
    enum en_paint { EN_NONE = 10, EN_SOLID } coat;
    int sides;
};
struct en_again { enum en_paint coat; };
