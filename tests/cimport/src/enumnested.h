/* enums declared inside records: their names and constants are file scope in C */
struct Shape {
    enum { SHAPE_BOX = 3, SHAPE_BALL = 4 } kind;
    enum Paint { PAINT_NONE = 10, PAINT_SOLID } coat;
    int sides;
};
struct Outer {
    struct Inner { enum { INNER_ON = 21 } mode; } first;
    union { enum { DEEP_ONE = 31 } deep; int raw; };
};
struct { enum { NAMELESS_ONE = 41 } kind; } nameless;
struct Again { enum Paint coat; };      /* Shape's, not another */
