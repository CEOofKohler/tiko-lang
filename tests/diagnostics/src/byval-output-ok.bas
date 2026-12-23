'' What still is a place.
function b( byref a as long ) byref as long : return a : end function
type PB as function( byref as long ) byref as long
dim i as integer = 5, j as integer = 2, x as long = 1, y as long = 9, t as string = "ab"
dim z as zstring * 20, pz as zstring ptr = @z
dim p as any ptr = @b
data 7, 8, 9
swap cint( i ), j
swap b( x ), y
swap cptr( PB, p )( x ), y
swap *@x, y
print i; j; x; y
read i, x, y
print i; x; y
lset t, "qr"
if x = 0 then line input "", *pz, 10
