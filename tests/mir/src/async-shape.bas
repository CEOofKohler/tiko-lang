'' The coroutine an async function lowers to (0022 section 9.2): a frame from coro.size and
'' malloc, coro.begin, the initial suspension, one per await, the final one, and coro.end in
'' the exit block. A destructor and a defer are live at the await, so its destroy edge runs both.
#import "std/async"
type Noisy
    as int32 id
    declare destructor( )
end type
destructor Noisy( )
    print this.id
end destructor
async function Stage( byval s as ustring, byval n as int32 ) as int32
    dim as Noisy a
    defer print s
    await async.Yield( )
    return n * 2
end function
print async.Run( Stage( "x", 21 ) )
