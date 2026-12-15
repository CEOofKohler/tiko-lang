'' An async procedure cannot run while compiling: there is no loop (0022 A09).
#import "std/async"
async function A( byval n as int32 ) as int32
    return n
end function
const K = A( 3 )
