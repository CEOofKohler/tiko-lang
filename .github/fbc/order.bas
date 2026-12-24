' the order of the calls in a chain of '&'
function f( byref s as string ) as string
    print "["; s; "]";
    return s
end function
print f( "a" ) & f( "b" ) & f( "c" )
