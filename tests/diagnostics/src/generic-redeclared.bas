declare function F( of T )( byval a as T ) as string
declare function F( of T )( byval a as T ) as string
function F( of T )( byval a as T ) as string
    return "F"
end function
declare function F( of T )( byval a as T ) as string
declare function H( of T as Integral )( byval a as T ) as string
declare function H( of T as Floating )( byval a as T ) as string
function J( of T )( byref a as T ) as string
    return "one"
end function
function J( of T )( a( any ) as T ) as string
    return "array"
end function
print F( 1ll )
