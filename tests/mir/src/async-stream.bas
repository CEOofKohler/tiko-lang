'' An async generator and a 'for each await' over it (0022 section 5.8, P7). The generator is one
'' coroutine with both kinds of suspension: its await's, and its yield's, which writes the
'' element at 48 and the state TS_YIELDED (6) -- a sync generator writes 3. The loop tests first:
'' each.test awaits MoveNextAsync, each.body copies Value( ) and runs the body, each.exit is
'' where 'exit for' goes; the iterator's destructor runs after the loop.
#import "std/async"
async generator function Count( byval n as int32 ) as int32
    for i as int32 = 1 to n
        await async.Yield( )
        yield i * 10
    next
end function
async function Sum( ) as int32
    dim as int32 t = 0
    for each await v in Count( 3 )
        if v = 30 then exit for
        t += v
    next
    return t
end function
print async.Run( Sum( ) )
