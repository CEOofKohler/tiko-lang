'' ...and into a 'ustring', which fbc-modern 1.20 takes and then reads the pointer as its descriptor.
dim shared zp as zstring ptr, ap as any ptr
dim u as ustring
u = zp
u = ap
type R : a as ustring : end type
dim r1 as R
r1.a = zp
sub byv( byval q as ustring ) : end sub
byv( zp )
function f( ) as ustring
	return zp
end function
u = *zp
