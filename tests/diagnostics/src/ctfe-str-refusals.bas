'' H5 stage 2: what string code computed while compiling REFUSES, each with its reason (TKO1386),
'' and one that is no request at all. Every constant
'' below is fbc's error 11 (probed 2026-12-13); fbc accepts the last line too.

function Up( byref s as string ) as string
    return ucase( s )
end function
function Wide( byref s as string ) as integer
    dim as wstring * 8 w = s
    return len( w )
end function
function Big( ) as integer
    return valint( "99999999999" )
end function
function Hx( ) as integer
    return valint( "&hFF" )
end function
function Fl( ) as string
    return str( 1.5 )
end function
function Twice( ) as integer
    dim as string ptr p = new string
    *p = "ab"
    delete p
    delete p
    return 1
end function
type WithStr
    as string s
    as long n
end type
function MkWS( ) as WithStr
    dim as WithStr r
    r.n = 1
    return r
end function

const S1 = Up( chr( 233 ) )               '' TKO1386: UCASE of text that is not ASCII
const S2 = Wide( chr( 200 ) )             '' TKO1386: a narrow-to-wide conversion of non-ASCII
const S3 = Big( )                         '' TKO1386: VAL out of range (strtoul differs by host)
const S4 = Hx( )                          '' TKO1386: VAL of a radix prefix
const S5 = Fl( )                          '' TKO1386: STR of a float
const S6 = hex( 255 ) & "h"               '' TKO1386: hex is not emulated
const S7 = Twice( )                       '' TKO1386: the runtime's allocator
const S8 = mkd( 1 )                       '' TKO1386: mkd is not emulated
dim shared ws as WithStr = MkWS( )        '' accepted by fbc and tiko: built at run time, no request
print S1, S2, S3, S4, S5, S6, S7, S8, ws.n
