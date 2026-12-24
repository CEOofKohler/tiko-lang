'' A ULONG variable still matches an unsigned 32-bit constant, in a plain SELECT, AS CONST and '='.
dim as ulong u = rgb( 255, 255, 255 )
dim as uinteger w = u
dim as integer i = u
select case u
case rgb( 0, 0, 0 )       : print "black"
case rgb( 255, 255, 255 ) : print "white"
case else                 : print "other"
end select
select case as const u
case rgb( 255, 255, 254 ) : print "near"
case rgb( 255, 255, 255 ) : print "white"
case else                 : print "other"
end select
select case w
case rgb( 255, 255, 255 ) : print "white"
case else                 : print "other"
end select
select case i
case rgb( 255, 255, 255 ) : print "white"
case else                 : print "other"
end select
select case u
case rgb( 1, 0, 0 ) to rgb( 255, 255, 255 ) : print "in range"
case else                                   : print "out of range"
end select
if u = rgb( 255, 255, 255 ) then print "equal" else print "not equal"
