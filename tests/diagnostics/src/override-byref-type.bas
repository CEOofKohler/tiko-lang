'' A BYREF RESULT IS OVERRIDDEN BY ITS OWN TYPE, or by one that extends it -- fbc error 225. A
'' caller through the base reads and writes the original type at the override's address.
type A extends object
    i as integer
end type
type B extends A
    j as integer
end type
type Other
    i as integer
end type
type P extends object
    declare virtual function f1( ) byref as long
    declare virtual function f2( ) byref as long
    declare virtual function f3( ) byref as long
    declare virtual function f4( ) byref as B
    declare virtual function f5( ) byref as A
    declare virtual function ok1( ) byref as long
    declare virtual function ok2( ) byref as long
    declare virtual function ok3( ) byref as A
    declare virtual function ok4( ) byref as const A
    declare virtual function ok5( ) byref as A ptr
end type
type C extends P
    declare function f1( ) byref as single override
    declare function f2( ) byref as string override
    declare function f3( ) byref as integer override
    declare function f4( ) byref as A override
    declare function f5( ) byref as Other override
    declare function ok1( ) byref as long override
    declare function ok2( ) byref as ulong override
    declare function ok3( ) byref as B override
    declare function ok4( ) byref as B override
    declare function ok5( ) byref as A ptr override
end type
