'' A ustring appended in place to a fixed narrow string. Alone it was an internal error (TKO0994);
'' in a chain its UTF-16 units went in as narrow text, and 'z &= u & s' appended one character.
type T
    z as zstring * 8
    h as ubyte
    f as string * 4
    q as long
end type
dim u as ustring, s as string, b as zstring * 20, v as T
u = "qrstuvwx" : s = "XY"
v.h = 9 : v.q = -1 : v.z = "ab" : v.f = "cd"
v.z &= u : v.f &= u
print "field ["; v.z; "]"; v.h; " ["; v.f; "]"; v.q
v.z = "ab" : v.z &= u & s : v.f &= u & s
print "field chain ["; v.z; "]"; v.h; " ["; v.f; "]"; v.q
b = "ab" : b &= u : print "var ["; b; "]"
b = "ab" : b &= u & s : print "chain ["; b; "]"
b = "ab" : b &= s & u & 5 : print "narrow first ["; b; "]"
b = "ab" : b &= mid( u, 2, 3 ) : print "call ["; b; "]"
dim p as zstring ptr = @b
b = "ab" : *p &= u & s : print "pointer ["; b; "]"
