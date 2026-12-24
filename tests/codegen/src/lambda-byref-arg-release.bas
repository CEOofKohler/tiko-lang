'' A lambda passed byref is a temporary object: it holds a copy of what it captures by value.
type Counted
    v as long
    declare constructor( )
    declare constructor( byref o as Counted )
    declare destructor( )
end type
dim shared as long live, seen
constructor Counted( ) : live += 1 : end constructor
constructor Counted( byref o as Counted ) : v = o.v : live += 1 : end constructor
destructor Counted( ) : live -= 1 : end destructor

sub Apply( of F )( byref f as F )
    f( )
end sub
function ApplyR( of F )( byref f as F ) as long
    return f( )
end function

dim as Counted k
k.v = 7
Apply( sub[ byval k ]( )
    print "inside " & k.v & " live " & live
end sub )
print "after live " & live

dim as long got = ApplyR( function[ byval k ]( ) as long
    return k.v + 1
end function )
print "result " & got & " live " & live

for i as long = 1 to 3
    Apply( sub[ byval k ]( )
        seen += live
    end sub )
next
print "loop " & seen & " live " & live

'' A byref capture is only an address: nothing is copied, and nothing is destroyed.
Apply( sub[ byref k ]( )
    k.v += 2
end sub )
print "byref " & k.v & " live " & live
