'' 'await spawn' of what spawn cannot run (0022 section 6.4, P3b): a method, a byref parameter, a lambda.
'' One report each, and nothing after it about the frame, the thunk or the await.
#import "std/async"
#import "std/tasks"
type W
    as int32 v
    declare function Get( ) as int32
end type
function W.Get( ) as int32
    return v
end function
sub ByRefP( byref x as int32 )
end sub
async function Main( ) as int32
    dim as W wv
    dim as int32 a = await spawn wv.Get( )
    dim as int32 k = 1
    await spawn ByRefP( k )
    var g = function( ) as int32
        return 1
    end function
    dim as int32 b = await spawn g( )
    return a + b
end function
discard async.Run( Main( ) )
