'' 'await spawn' with no '#import "std/tasks"' (0022 P3b): TKO0423, naming spawn.
#import "std/async"
function F( ) as int32
    return 1
end function
async function Main( ) as int32
    return await spawn F( )
end function
discard async.Run( Main( ) )
