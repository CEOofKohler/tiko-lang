type U1 : as boolean f : end type
dim shared as boolean b
dim as boolean ptr p = @b
dim as string s = "a"
dim as wstring * 4 w = "a"
dim as U1 u
dim as boolean ar( 1 )
function r( ) as boolean
    return "a"
end function
b = "a"
b = s
b = w
b = s & "x"
*p = "a"
u.f = "a"
ar( 0 ) = "a"
poke boolean, p, "a"
select case b : case "a" : end select
select case s : case b : end select
s = b
b = 5
b = cbool( "true" )
