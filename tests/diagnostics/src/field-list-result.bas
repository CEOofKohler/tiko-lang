'' An untyped 'type( ... )' as a procedure's result -- 'return', 'function =', 'f =' inside f,
'' 'property =' and 'operator =' -- judged by the result's type. Each line is refused alone by fbc 1.10.1.
type N : a as long : b as long : end type
type V : x as long : n as N : fx( 0 to 1 ) as long : y as long : end type
dim shared k as long = 6
type Q
    w as long
    declare function m( ) as V
    declare property p( ) as V
    declare operator cast( ) as V
end type
function f1( ) as V
    function = type( 1, { 2, k }, { k, 4 }, 9 )
end function
function f2( ) as V
    function = type( 1, ( 2, k ), { k, 4 }, 9, 10 )
end function
function f3( ) as V
    return type( 1, { 2, k }, { k, 4 }, 9 )
end function
function f4( ) as V
    return type( 1, ( 2, k ), { k, 4 }, 9, 10 )
end function
function f5( ) as V
    f5 = type( 1, { 2, k }, { k, 4 }, 9 )
end function
function Q.m( ) as V
    return type( 1, ( 2, k ), { k, 4 }, 9, 10 )
end function
property Q.p( ) as V
    property = type( 1, { 2, k }, { k, 4 }, 9 )
end property
operator Q.cast( ) as V
    operator = type( 1, { 2, k }, { k, 4 }, 9 )
end operator
'' Legal, and left alone:
function g1( ) as V
    function = type( 1, ( 2, k ), { k, 4 }, 9 )
end function
function g2( ) as V
    return type( 1, ( 2, k ), { k, 4 } )
end function
