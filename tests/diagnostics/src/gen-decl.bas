'' 0022 generators: what may not be one (TKO1403), byref parameters (TKO1407), 'yield' as a name
'' inside one (TKO1405), 'return' with a value (TKO1404), an async one (TKO1409).
#import "std/containers"

generator sub NotAFunction( )
end sub

generator function ByrefParam( byref x as int32 ) as int32
    yield x
end function

generator function Named( ) as int32
    dim as int32 yield = 2
end function

generator function Returns( ) as int32
    return 5
end function

async generator function Stream( ) as int32
end function

type Holder
    as int32 x
    declare generator constructor( )
end type

generator function G overload( byval n as int32 ) as int32
    yield n
end function
function G overload( byval n as int32 ) as int32
    return n
end function
