'' A second body of a generic that was forward-declared: the first joined the DECLARE.
declare function F( of T as Integral )( byval a as T ) as long
declare function F( of T as Floating )( byval a as T ) as long
function F( of T as Integral )( byval a as T ) as long
    return 1
end function
function F( of U as Integral )( byval a as U ) as long        '' already defined
    return 2
end function
function F( of T as Floating )( byval a as T ) as long
    return 3
end function
print F( 1 ), F( 2.5 )
