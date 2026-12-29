/* fntypedef.h -- a typedef of a function type, used through a pointer. */
typedef int handler(int);
typedef void notify(void);

struct ft_ops {
    handler *cb;
    int      n;
};

handler *ft_pick(struct ft_ops *o);
void     ft_set(struct ft_ops *o, handler *h);
notify **ft_slots(int n);
