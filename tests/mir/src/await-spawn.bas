'' 'await spawn f( a )' (0022 section 6.4, P3b): the thunk, the make procedure and the site.
#import "std/async"
#import "std/tasks"
function F( byval s as ustring, byval n as int32 ) as int32
    return len( s ) + n
end function
async function A( ) as int32
    return await spawn F( "abc", 4 )
end function
print async.Run( A( ) )
