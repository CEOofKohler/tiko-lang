'' See tests/diagnostics/generic-infer-overload-tie.test.

function Id( of T )( byval a as T ) as string
    return str( sizeof( T ) )
end function
function Am overload ( byval a as int16, byval b as float64 ) as int16
    return a
end function
function Am overload ( byval a as float64, byval b as int16 ) as float64
    return a
end function

print Id( Am( 1, 1 ) )
