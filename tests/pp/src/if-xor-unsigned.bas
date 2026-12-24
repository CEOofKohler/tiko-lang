'' The three operators of the loosest level over unsigned, mixed and signed operands. A wrong branch
'' is an #error.
#define ALL64 18446744073709551615ull
#if (ALL64 or 0ull) <= 0
    #error or
#endif
#if (ALL64 xor 0ull) <= 0
    #error xor
#endif
#if (ALL64 xor 0) <= 0
    #error xor, one operand unsigned
#endif
#if (0ull eqv 0ull) <= 0
    #error eqv
#endif
#if (0ull imp 0ull) <= 0
    #error imp
#endif
#if (ALL64 xor 1ull) \ 2 <> 9223372036854775807
    #error the quotient of an unsigned xor
#endif
'' Signed operands stay signed.
#if (-1 xor 0) >= 0
    #error xor, signed
#endif
#if (0 eqv 0) <> -1
    #error eqv, signed
#endif
#if (1 imp 0) <> -2
    #error imp, signed
#endif
print "ok"
