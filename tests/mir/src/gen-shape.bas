'' A generator's coroutine in MIR (0022 section 5.8): the ramp as an async one's, then at each
'' 'yield' the value constructed in the header's slot at 48, the state YIELDED (3) and a
'' suspension. Its destroy edge destroys the value, then runs the defer and the destructor live
'' there; its resume edge destroys the value. Completion is DONE (4) with no value.
#import "std/containers"

type Noisy
    as int32 id
    declare destructor( )
end type
destructor Noisy( )
    print "-"; id
end destructor

generator function Stage( byval s as ustring ) as ustring
    dim as Noisy a
    defer print "d"
    yield s & "!"
end function

for each w as ustring in Stage( "x" )
    print w
next
