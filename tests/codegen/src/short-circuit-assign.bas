'' 'andalso=' and 'orelse=' read a target and store to it, and make its calls once.
type Pair
    x as long
    y as long
end type
type Bits
    a : 8 as long
    b : 8 as long
end type
dim shared as long calls, sides
dim shared as Pair p
dim shared as Bits u( 0 to 2 )
dim shared d( any ) as long
redim d( 0 to 1 )

function Idx( ) as long
    calls += 1
    return calls
end function
function Obj( ) byref as Pair
    calls += 1
    return p
end function
function Side( ) as long
    sides += 1
    return 7
end function
function Grow( ) as long
    redim preserve d( 0 to 5000 )
    return 0
end function

dim as long a( 1 to 3 )
a( 1 ) = 5
a( Idx( ) ) andalso= 1
print "and element " & a( 1 ) & "," & a( 2 ) & "," & a( 3 ) & " calls " & calls
calls = 1 : a( 1 ) = 0
a( Idx( ) ) orelse= 7
print "or element " & a( 1 ) & "," & a( 2 ) & "," & a( 3 ) & " calls " & (calls - 1)

calls = 0 : p.x = 5 : p.y = 8
Obj( ).x andalso= 1
print "byref " & p.x & "," & p.y & " calls " & calls

dim as long k = 0
k andalso= Side( )
print "short " & k & " sides " & sides
k = 5
k andalso= Side( )
print "long " & k & " sides " & sides
d( 1 ) = 5
d( 1 ) andalso= Grow( )
print "moved " & d( 1 ) & "," & d( 5000 )

calls = 0 : u( 1 ).a = 4 : u( 1 ).b = 3
u( Idx( ) ).a andalso= Side( )
print "bitfield " & u( 1 ).a & "," & u( 1 ).b & "," & u( 2 ).a & " calls " & calls
calls = 0
u( Idx( ) ).a andalso= 0
print "bitfield off " & u( 1 ).a & "," & u( 1 ).b & "," & u( 2 ).a & " calls " & calls

dim as boolean t = true, f
t andalso= (k = 0)
f orelse= (k <> 0)
print "boolean " & cint( t ) & " " & cint( f )
