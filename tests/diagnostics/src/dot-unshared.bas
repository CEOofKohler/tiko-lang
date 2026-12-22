dim as long y
print .y
print ..y
.y = 1
..y += 1
var v = 1
print .v
redim as long r( 3 )
print .r( 1 )
for i as long = 1 to 2
    print .i
next
print .below
dim shared as long below
common as long c1
print .c1
sub s( )
    print .y
    print ..y
    print .c1
    print .below
end sub
sub d( byval a as long = .y )
end sub
type T1
    as long a
end type
dim as T1 t
with t
    print ..y
end with
dim as typeof( .y ) z
print sizeof( .y )
.f
sub f( )
end sub
.width = 5
print ..nope
