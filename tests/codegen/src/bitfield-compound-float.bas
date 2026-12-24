'' A compound assignment to a bitfield works in the operator's own type, then converts.
type Rec
    a : 8 as long
    b : 8 as long
end type
dim shared as Rec r
sub Show( byref what as string )
    print what & " is " & r.a & " beside " & r.b
end sub
r.b = 77
r.a = 4 : r.a *= 1.5 : Show( "*= 1.5" )
r.a = 1 : r.a += 0.5 : Show( "+= 0.5" )
r.a = 9 : r.a -= 2.5 : Show( "-= 2.5" )
r.a = 2 : r.a -= 3.5 : Show( "-= 3.5" )
dim as single f = 1.5
r.a = 5 : r.a *= f : Show( "*= single" )
r.a = 8 : r.a /= 2 : Show( "/= 2" )
r.a = 7 : r.a /= 4 : Show( "/= 4" )
r.a = 3 : r.a ^= 2 : Show( "^= 2" )
'' Two integers stay integers.
r.a = 7 : r.a += 1 : Show( "+= 1" )
r.a = 1 : r.a -= 2 : Show( "-= 2" )
r.a = 9 : r.a \= 2 : Show( "idiv 2" )
r.a = 9 : r.a mod= 4 : Show( "mod= 4" )
r.a = 13 : r.a and= 6 : Show( "and= 6" )
r.a = 5 : r.a shl= 2 : Show( "shl= 2" )
'' A boolean field rounds the result, as a store does.
type Flags
    p : 1 as boolean
    q : 1 as boolean
    s : 1 as boolean
end type
dim as Flags b
b.s = true
b.p += 0.5 : b.q += 0.7 : b.s *= 0.5
print "boolean " & b.p & " " & b.q & " " & b.s
