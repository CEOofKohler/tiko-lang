'' VALLNG WHILE COMPILING, AT ITS LIMIT. A number past 2^63 - 1 is refused (TKO1386), as the run
'' time's answer for it is not computed here. Past 2^64 it was not: the digits are taken in at 64
'' bits, the product wrapped before it was compared, and the text of 2^64 gave 0 and that of
'' 20000000000000000000 gave 1553255926290448384, where the program has -1 for both. The largest
'' and the smallest number that are computed stay. Each text is built in two pieces, so that only
'' the call can work it out.

function Past64( ) as longint
    dim as string s = "1844674407370955161"
    s &= "6"
    return vallng( s )
end function
function Twenty( ) as longint
    dim as string s = "2000000000000000000"
    s &= "0"
    return vallng( s )
end function
function Past63( ) as longint
    dim as string s = "922337203685477580"
    s &= "8"
    return vallng( s )
end function
function Most( ) as longint
    dim as string s = "922337203685477580"
    s &= "7"
    return vallng( s )
end function
function Least( ) as longint
    dim as string s = "-922337203685477580"
    s &= "7"
    return vallng( s )
end function

const K1 = Past64( )                      '' TKO1386: 2^64, was 0
const K2 = Twenty( )                      '' TKO1386: was 1553255926290448384
const K3 = Past63( )                      '' TKO1386: 2^63, as before
const K4 = Most( )                        '' computed: 9223372036854775807
const K5 = Least( )                       '' computed: -9223372036854775807
print K1, K2, K3, K4, K5
