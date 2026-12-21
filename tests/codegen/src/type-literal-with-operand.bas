'' 'type<T>.x' in a WITH block: a member of T's default value when T has a constructor,
'' declared or implicit, and 'type<T>( .x )' when it has none. Output is fbc 1.10.1's.
type T                       '' an implicit constructor: '= 5'
    x as long = 5
end type
type C                       '' a declared one
    x as long = 6
    declare constructor( )
end type
constructor C( ) : x = 7 : end constructor
type P1 : x as long : end type   '' none
type WP
    x as P1
    declare function G( ) as P1
end type
function WP.G( ) as P1 : return x : end function
type W : x as long = 9 : end type
dim ww as W
print type<T>.x
print type<C>.x
with ww
    print type<C>.x
    print type<T>.x
end with
dim wq as WP
wq.x.x = 42
with wq
    dim q as P1 = type<P1>.G( )
    print q.x
end with
