'' Where 'await' cannot go, and what cannot be awaited (0022 sections 5.2, 6.1, 7.1, 7.3).
#import "std/async"
#import "std/tasks"
type NotAwaitable
    as int32 v
end type
async function A( byval n as int32 ) as int32
    dim as NotAwaitable x
    dim as int32 r = await x
    defer await async.Yield( )
    return n
end function
async function B( byval n as int32 ) as int32
    on error goto handler
    on local error goto handler
    on n goto fine
fine:
    return n
handler:
    return 0
end function
async function C( byval ch as tasks.Channel( of int32 ) ) as int32
    dim as int32 v
    select channel
        case receive v from ch : v += await A( 1 )
        case timeout 10       : print "t"
    end select
    return v
end function
sub E( byval ch as tasks.Channel( of int32 ) )
    dim as int32 v
    select channel
        case receive v from ch
            var f = async function( ) as int32
                await async.Yield( )
                return 1
            end function
    end select
end sub
