'' regex-redux: match and replace DNA patterns with PCRE2 (JIT).

#define PCRE2_CODE_UNIT_WIDTH 8
#include once "pcre2.bi"
'' pcre2.bi's unsuffixed names are recursive #defines fbc refuses: the _8 names are the real ones.
#include once "crt/stdio.bi"
#include once "crt/string.bi"
#ifdef __FB_WIN32__
#include once "crt/io.bi"
#include once "crt/fcntl.bi"
#endif

function Compile( byref pattern as const string ) as pcre2_code_8 ptr
    dim as long errc
    dim as PCRE2_SIZE errOffset
    dim as pcre2_code_8 ptr re = pcre2_compile_8( cast( PCRE2_SPTR8, strptr( pattern ) ), _
        PCRE2_ZERO_TERMINATED, 0, @errc, @errOffset, 0 )
    pcre2_jit_compile_8( re, PCRE2_JIT_COMPLETE )
    return re
end function

function CountMatches( byref pattern as const string, byval s as const ubyte ptr, byval length as uinteger ) as uinteger
    dim as pcre2_code_8 ptr re = Compile( pattern )
    dim as pcre2_match_data_8 ptr md = pcre2_match_data_create_from_pattern_8( re, 0 )
    dim as PCRE2_SIZE ptr ov = pcre2_get_ovector_pointer_8( md )
    dim as uinteger count = 0
    dim as PCRE2_SIZE off = 0
    do while pcre2_jit_match_8( re, s, length, off, 0, md, 0 ) > 0
        count += 1
        off = ov[1]
    loop
    pcre2_match_data_free_8( md )
    pcre2_code_free_8( re )
    return count
end function

'' Every match of pattern in src replaced by rep, into dst; returns dst's length.
function ReplaceAll( byref pattern as const string, byval src as const ubyte ptr, byval length as uinteger, _
                     byref rep as const string, byval dst as ubyte ptr ) as uinteger
    dim as pcre2_code_8 ptr re = Compile( pattern )
    dim as pcre2_match_data_8 ptr md = pcre2_match_data_create_from_pattern_8( re, 0 )
    dim as PCRE2_SIZE ptr ov = pcre2_get_ovector_pointer_8( md )
    dim as uinteger repLen = len( rep ), o = 0
    dim as PCRE2_SIZE off = 0
    do while pcre2_jit_match_8( re, src, length, off, 0, md, 0 ) > 0
        memcpy( dst + o, src + off, ov[0] - off )
        o += ov[0] - off
        memcpy( dst + o, strptr( rep ), repLen )
        o += repLen
        off = ov[1]
    loop
    memcpy( dst + o, src + off, length - off )
    o += length - off
    pcre2_match_data_free_8( md )
    pcre2_code_free_8( re )
    return o
end function

function ReadAll( byval f as FILE ptr, byref length as uinteger ) as ubyte ptr
    dim as uinteger cap = 1 shl 20, n = 0
    dim as ubyte ptr buf = allocate( cap )
    do
        if n = cap then
            cap *= 2
            buf = reallocate( buf, cap )
        end if
        dim as uinteger got = fread( buf + n, 1, cap - n, f )
        if got = 0 then
            exit do
        end if
        n += got
    loop
    length = n
    return buf
end function

#ifdef __FB_WIN32__
_setmode( _fileno( stdin ), _O_BINARY )
_setmode( _fileno( stdout ), _O_BINARY )
#endif

dim as string variants( 0 to 8 ) = { _
    "agggtaaa|tttaccct", _
    "[cgt]gggtaaa|tttaccc[acg]", _
    "a[act]ggtaaa|tttacc[agt]t", _
    "ag[act]gtaaa|tttac[agt]ct", _
    "agg[act]taaa|ttta[agt]cct", _
    "aggg[acg]aaa|ttt[cgt]ccct", _
    "agggt[cgt]aa|tt[acg]accct", _
    "agggta[cgt]a|t[acg]taccct", _
    "agggtaa[cgt]|[acg]ttaccct" }

dim as string substFrom( 0 to 4 ) = { "tHa[Nt]", "aND|caN|Ha[DS]|WaS", "a[NSt]|BY", "<[^>]*>", $"\|[^|][^|]*\|" }
dim as string substTo( 0 to 4 ) = { "<4>", "<3>", "<2>", "|", "-" }

dim as uinteger ilen
dim as ubyte ptr sq = ReadAll( stdin, ilen )
'' room for the substitutions, which can lengthen the text
dim as ubyte ptr a = allocate( ilen * 2 + 16 ), b = allocate( ilen * 2 + 16 )
dim as uinteger clen = ReplaceAll( !">.*\n|\n", sq, ilen, "", a )

for i as long = 0 to 8
    print variants( i ) & " " & CountMatches( variants( i ), a, clen ) & !"\n";
next

dim as uinteger length = clen
for i as long = 0 to 4
    length = ReplaceAll( substFrom( i ), a, length, substTo( i ), b )
    swap a, b
next
print !"\n" & ilen & !"\n" & clen & !"\n" & length & !"\n";
deallocate( sq )
deallocate( a )
deallocate( b )
