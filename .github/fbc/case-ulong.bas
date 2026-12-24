' what does fbc make of an unsigned 32-bit constant beside a LONG?
dim as long a = rgb( 255, 255, 255 )
print "a"; a
select case a
case rgb( 255, 255, 255 ) : print "plain: match"
case else                 : print "plain: no match"
end select
select case a
case &hFFFFFFFFul : print "literal: match"
case else         : print "literal: no match"
end select
dim as ulong u = &hFFFFFFFFul
select case a
case u    : print "variable: match"
case else : print "variable: no match"
end select
print "equal"; (a = rgb( 255, 255, 255 )); (a = u); (a = &hFFFFFFFFul)
select case as const a
case -1   : print "as const: -1"
case else : print "as const: else"
end select
print "arith"; a + rgb( 0, 0, 0 ); u + 1
