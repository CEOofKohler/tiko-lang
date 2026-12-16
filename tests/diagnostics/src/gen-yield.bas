'' 0022 generators: 'yield' in a 'defer' and a 'select channel' (TKO1406), 'on error' (TKO1396), a
'' value of the wrong type (TKO0702, TKO0738), a generator in a constant (TKO1408).
#import "std/containers"
#import "std/tasks"

type Pt
    as int32 x
end type

generator function InDefer( ) as int32
    defer yield 1
    yield 2
end function

generator function InSelect( byval ch as tasks.Channel( of int32 ) ) as int32
    dim as int32 v
    select channel
        case receive v from ch : yield v
        case timeout 10       : print "t"
    end select
end function

generator function Handler( ) as int32
    on error goto fail
    yield 1
fail:
end function

generator function Wrong( ) as int32
    dim as Pt p
    yield "text"
    yield p
end function

generator function Three( byval n as int32 ) as int32
    yield n
end function

const k = Three( 3 )
