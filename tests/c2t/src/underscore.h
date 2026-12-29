/* underscore.h -- macros whose name or parameter is exactly '_' (gettext's shorthand). */
const char *under_text(const char *s);

#define _(s) under_text(s)
#define UNDER_NEXT(_) ((_) + 1)
