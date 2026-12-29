'' VALLNG AND VALINT WHILE COMPILING, AT THE LARGEST AND THE SMALLEST NUMBER THEY COMPUTE, beside the
'' same calls in the program. One more and the constant is refused (diagnostics/ctfe-vallng-range).
'' Each text is built in two pieces, so that only the call can work it out.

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
function Most32( ) as long
    dim as string s = "214748364"
    s &= "7"
    return valint( s )
end function
function Least32( ) as long
    dim as string s = "-214748364"
    s &= "7"
    return valint( s )
end function

const K1 = Most( )
const K2 = Least( )
const K3 = Most32( )
const K4 = Least32( )

print "lng"; K1; K2; Most( ); Least( )
print "int"; K3; K4; Most32( ); Least32( )
