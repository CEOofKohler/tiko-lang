type U
    screen as long
    width as long
    color as long
end type
function Same( byval a as long, byval b as long ) as boolean
    return a = b
end function
var w = width
var c = color
var p = screen
print sizeof( w ), sizeof( c ), sizeof( p )
print width = w, (color and 0) + 1, Same( width, width( ) )
if screen = p then print "same page"
print len( dir ), "[" & dir & "]"
dim r as U
r.width = 5
r.color = 9
with r
    print .width, .color
end with
if len( command ) > 1000 then      '' never: a key, a mode list and a page copy
    dim g as long = getkey
    print getkey, screenlist, pcopy
end if
