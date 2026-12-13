type Pt
    as int32 x, y
end type
function Smaller( of T as Ordered )( byref a as T, byref b as T ) as T
    if a < b then return a
    return b
end function
function Twice( of T as Arithmetic )( byval a as T ) as T
    return a + a
end function
dim as Pt p1, p2
print Smaller( p1, p2 ).x
dim as string s = "x"
print Twice( s )
