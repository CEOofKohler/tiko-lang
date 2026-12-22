type P1 : x as long : declare sub m( ) : end type
sub P1.m( ) : print .x : end sub
print type<P1>( .x ).x
dim as P1 q = type<P1>.x
dim as long a = .x
.x = 3
.x( 3 )
a = 1 + .zz
if .zz then a = 2
print iif( .zz, 1, 2 )
for i as long = .n to 3 : next
with q
 print .x
end with
print .x
