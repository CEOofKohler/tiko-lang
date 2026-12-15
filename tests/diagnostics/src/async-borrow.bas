'' W01: the task of an async method keeps 'this'; storing it is allowed, and warned about.
#import "std/async"
type Counter
    as int32 n
    declare async function Bump( byval k as int32 ) as int32
end type
async function Counter.Bump( byval k as int32 ) as int32
    this.n += k
    return this.n
end function
async function Main( ) as int32
    dim as Counter cn
    dim as async.Task( of int32 ) t = cn.Bump( 1 )
    t = cn.Bump( 2 )
    return await cn.Bump( 3 )
end function
print async.Run( Main( ) )
