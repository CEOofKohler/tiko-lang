'' A constructor's 'byref a as Z8', Z8 a name for a 'zstring * 8', given a STRING. See the .test.
'' A wrong text is part of an address, so each line prints a verdict and not the text.
type Z8 as zstring * 8
type T
    z as Z8
    declare constructor( byref a as Z8 )
end type
constructor T( byref a as Z8 )
    z = a
end constructor
sub Show( byref a as Z8 )
    if a = "hello" then print "sub: ok" else print "sub: wrong text"
end sub

dim as string s = "hello"
dim as Z8 z = "fixed"
Show( s )
dim as T ptr p = new T( s )
if p->z = "hello" then print "new: ok" else print "new: wrong text"
delete p
dim as T o = T( s )
if o.z = "hello" then print "call: ok" else print "call: wrong text"
dim as T oz = T( z )
if oz.z = "fixed" then print "fixed: ok" else print "fixed: wrong text"
