function G( of T )( byref x as T ) as string : return "T" : end function
function G( of U )( byref y as U ) as string : return "U" : end function
function H( of T )( byval x as T, byval y as int32 ) as string : return "1" : end function
function H( of T )( byval x as int32, byval y as T ) as string : return "2" : end function
dim as int32 a = 1
print H( a, a )
