'' 'for each await' (0022 section 5.8, P7): only in an async procedure (TKO1410), never 'byref'
'' (TKO1411), never a name list (TKO1412), and over a sequence with the protocol (TKO1413).
#import "std/async"
#import "std/containers"

async generator function Count( byval n as int32 ) as int32
    yield n
end function

sub NotAsync( )
    for each await v in Count( 1 )
        print v
    next
end sub

async function Byref_( ) as int32
    for each await byref v in Count( 1 )
    next
    return 0
end function

async function Names( ) as int32
    for each await (a, b) in Count( 1 )
    next
    return 0
end function

async function NoProto( ) as int32
    dim as containers.Array( of int32 ) xs
    for each await v in xs
    next
    return 0
end function
