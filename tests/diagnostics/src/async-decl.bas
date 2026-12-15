'' What cannot be async, and what an async procedure's parameters may be (0022 sections 5.1, 5.3).
#import "std/async"
async function F overload( byval n as int32 ) as int32
    return n
end function
function F overload( byval n as int32 ) as int32
    return n
end function
type T
    as int32 v
    declare async constructor( )
end type
async function ByrefResult( ) byref as int32
    static as int32 z
    return z
end function
async function ByrefParam( byref n as int32 ) as int32
    return n
end function
async function AwaitParam( byval await as int32 ) as int32
    dim as int32 await2
    return 0
end function
async function AwaitLocal( ) as int32
    dim as int32 await
    return 0
end function
declare async function G( byval n as int32 ) as int32
function G( byval n as int32 ) as int32
    return n
end function
