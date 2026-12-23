type B
    k as long
end type
type D extends B
end type
dim n as sub( byref as long ), c as sub( byref as const long )
n = c
c = n
dim np as function( ) as long ptr, cp as function( ) as const long ptr
np = cp
cp = np
dim bv as sub( byval as B ), dv as sub( byval as D )
dv = bv
bv = dv
dim br as function( ) byref as B, dr as function( ) byref as D
br = dr
dr = br
dim q as sub( byval as sub( byref as const long ) )
q( n )
q( c )
