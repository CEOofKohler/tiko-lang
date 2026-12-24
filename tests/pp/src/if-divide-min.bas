'' The one quotient of two 64-bit integers that does not fit in one, and its neighbours. A wrong
'' branch is an #error.
#define MIN64 (-9223372036854775807 - 1)
#if MIN64 \ -1 <> 0
    #error min divided by -1
#endif
#if MIN64 mod -1 <> 0
    #error min mod -1
#endif
#if (MIN64 + 1) \ -1 <> 9223372036854775807
    #error min + 1 divided by -1
#endif
#if MIN64 \ 1 <> MIN64
    #error min divided by 1
#endif
#if (7 \ -1 <> -7) orelse (7 mod -1 <> 0) orelse (-7 mod 4 <> -3)
    #error small operands
#endif
print "ok"
