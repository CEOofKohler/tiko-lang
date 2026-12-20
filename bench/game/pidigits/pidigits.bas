'' pidigits: the digits of pi, by the unbounded spigot algorithm on GMP integers.

#include once "gmp.bi"
#ifdef __FB_WIN32__
#include once "crt/io.bi"
#include once "crt/fcntl.bi"
#endif

dim shared as __mpz_struct tmp1, tmp2, acc, den, num

function ExtractDigit( byval nth as culong ) as culong
    mpz_mul_ui( @tmp1, @num, nth )
    mpz_add( @tmp2, @tmp1, @acc )
    mpz_tdiv_q( @tmp1, @tmp2, @den )
    return mpz_get_ui( @tmp1 )
end function

sub EliminateDigit( byval d as culong )
    mpz_submul_ui( @acc, @den, d )
    mpz_mul_ui( @acc, @acc, 10 )
    mpz_mul_ui( @num, @num, 10 )
end sub

sub NextTerm( byval k as culong )
    dim as culong k2 = k * 2 + 1
    mpz_addmul_ui( @acc, @num, 2 )
    mpz_mul_ui( @acc, @acc, k2 )
    mpz_mul_ui( @den, @den, k2 )
    mpz_mul_ui( @num, @num, k )
end sub

#ifdef __FB_WIN32__
_setmode( _fileno( stdout ), _O_BINARY )
#endif

dim as long n = iif( len( command( 1 ) ) > 0, valint( command( 1 ) ), 30 )
mpz_init( @tmp1 )
mpz_init( @tmp2 )
mpz_init_set_ui( @acc, 0 )
mpz_init_set_ui( @den, 1 )
mpz_init_set_ui( @num, 1 )
dim as string digits
dim as culong k = 0
dim as long i = 0
do while i < n
    k += 1
    NextTerm( k )
    if mpz_cmp( @num, @acc ) > 0 then
        continue do
    end if
    dim as culong d = ExtractDigit( 3 )
    if d <> ExtractDigit( 4 ) then
        continue do
    end if
    digits &= chr( asc( "0" ) + d )
    i += 1
    if len( digits ) = 10 orelse i = n then
        print left( digits & space( 10 ), 10 ) & !"\t:" & i & !"\n";
        digits = ""
    end if
    EliminateDigit( d )
loop
