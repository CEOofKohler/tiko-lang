'' See ../own-result-op-bad.test.
type T
	v as long
	declare function r( ) as integer
end type
function f1( ) as integer
	f1 = 1
	f1 += 1
end function
function f2( ) as string
	f2 = "a"
	f2 &= "b"
end function
function T.r( ) as integer
	r = 1
	r -= 1
end function
function f3( ) as integer
	function = 1
	f3 = 2
end function
