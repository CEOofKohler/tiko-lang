'' A reference rebound through a 'byref as T ptr' parameter that is given '@r'. See the .test.
type Rec
    zs as zstring * 4
    tail as long
end type
dim shared as long b = 2, d = 4
function h( byref p as long ptr ) as long
    p = @b
    return 7
end function
function hv( byref p as long ptr ) as long
    p = @d
    return 9
end function
sub setz( byref p as zstring ptr, byval q as zstring ptr )
    p = q
end sub
sub look( byval p as zstring ptr )
end sub

dim as long a = 1
dim byref r as long = a
r = h( @r )
print a; b
dim as long c = 3
dim byref rv as long = c
rv = hv( varptr( rv ) )
print c; d
dim as zstring * 4 z = "abc"
dim as zstring * 12 z2 = "longer text"
dim byref rz as zstring = z
setz( @rz, @z2 )
rz = "0123456789"
print z; " "; z2
'' A byval pointer only reads the address: the reference still has the length of what it was bound to.
dim as Rec t
t.tail = 77
dim byref ry as zstring = t.zs
look( @ry )
ry = "abcdefghijkl"
print t.zs; t.tail
