' a plain boolean and a boolean bitfield, from a fraction and from an even number
type T
    a : 1 as boolean
    b as boolean
end type
dim as T x
dim as double half = 0.5, small = 0.2, big = 1.5
dim as long four = 4
dim as boolean p = half
print "plain half"; p
p = small : print "plain small"; p
p = four : print "plain four"; p
x.a = half : print "bits half"; x.a
x.a = small : print "bits small"; x.a
x.a = big : print "bits big"; x.a
x.a = four : print "bits four"; x.a
x.b = half : print "field half"; x.b
print "cbool"; cbool( half ); cbool( small )
print iif( half, "iif true", "iif false" )
if half then print "if true" else print "if false"
