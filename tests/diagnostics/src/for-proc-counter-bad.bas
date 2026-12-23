'' See ../for-proc-counter-bad.test.
enum E : k : end enum
type U
	p_ as integer
	declare property p( ) as integer
	declare sub m( )
	declare sub m2( )
	declare function f( ) as integer
end type
property U.p( ) as integer : return 1 : end property
function U.f( ) as integer : return 1 : end function
dim shared vv as integer
function fv( ) as integer : return 1 : end function
function fb( ) byref as integer : return vv : end function
sub sx( ) : end sub
const c = 5
for fv = 1 to 2 : next
for fb = 1 to 2 : next
for sx = 1 to 2 : next
for c = 1 to 2 : next
for k = 1 to 2 : next
for rnd = 1 to 2 : next
for len = 1 to 2 : next
sub U.m( ) : for p = 1 to 2 : next : end sub
sub U.m2( ) : for f = 1 to 2 : next : end sub
function own( ) as integer
	for own = 1 to 2 : next
	return 1
end function
