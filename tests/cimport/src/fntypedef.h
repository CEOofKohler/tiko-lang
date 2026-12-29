/* fntypedef.h -- a typedef of a FUNCTION type, used through a pointer (as OpenSSL's
   pem_password_cb is). In C every 'handler *' below is one function pointer, 8 bytes. */
typedef int handler(int);
typedef void notify(void);

typedef struct ft_ops {
    handler *cb;
    int      n;
} ft_ops;

handler *ft_pick(ft_ops *o);
void     ft_set(ft_ops *o, handler *h);
notify **ft_slots(int n);       /* a pointer to such a pointer: one 'ptr' */
