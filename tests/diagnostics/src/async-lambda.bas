'' An async lambda copies its captures into the task; a byref capture could dangle (0022 A11).
#import "std/async"
async function Main( ) as int32
    dim as int32 z = 1
    var g = async function[ byref z ]( ) as int32
        return z
    end function
    var h = async function[ byval z ]( ) as int32
        return z
    end function
    return await h( )
end function
print async.Run( Main( ) )
