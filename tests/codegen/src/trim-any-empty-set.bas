'' An empty set after 'any' trims nothing, whatever string it is and whether it is a literal or a
'' variable that was never given a text.
dim as ustring u = "  a  ", e, e2 = "x"
dim as string s = "  a  ", n
dim as ustring * 6 f = "  a"
e2 = ""

print "string [" & trim( s, any n ) & "]"
print "literal [" & trim( u, any "" ) & "]"
print "trim [" & trim( u, any e ) & "]"
print "ltrim [" & ltrim( u, any e ) & "]"
print "rtrim [" & rtrim( u, any e ) & "]"
print "emptied [" & trim( u, any e2 ) & "]"
print "narrow set [" & trim( u, any n ) & "]"
print "pattern [" & trim( u, e ) & "]"

'' A set with something in it, and no set at all.
dim as ustring blanks = " "
print "set [" & trim( u, any blanks ) & "] [" & ltrim( u, any blanks ) & "] [" & rtrim( u, any blanks ) & "]"
print "plain [" & trim( u ) & "] [" & ltrim( u ) & "] [" & rtrim( u ) & "] [" & trim( f ) & "]"
