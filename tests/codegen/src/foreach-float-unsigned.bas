'' FOR EACH converts a float element to an unsigned variable as an assignment does.
type Walker
    as long pos_
    declare function IsValid( ) as boolean
    declare function Value( ) as double
    declare sub MoveNext( )
end type
function Walker.IsValid( ) as boolean
    return pos_ < 2
end function
function Walker.Value( ) as double
    if pos_ = 0 then return 7.0
    return 3000000000.0
end function
sub Walker.MoveNext( )
    pos_ += 1
end sub
type Source
    as long unused
    declare function GetIterator( ) as Walker
end type
function Source.GetIterator( ) as Walker
    dim as Walker w
    return w
end function

dim as double d( 0 to 1 ) = { 7.0, 3000000000.0 }
dim as double big( 0 to 1 ) = { 7.0, 1e19 }
dim as single s( 0 to 0 ) = { 3e9 }
dim as double small( 0 to 1 ) = { -2.5, 2.6 }
dim as ubyte b( 0 to 0 ) = { 200 }
dim as Source src

dim as ulong a4 = d( 1 )
dim as ulongint a8 = big( 1 )
print "assigned " & a4 & " " & a8

for each u as ulong in d
    print "ulong " & u
next
for each u as ulongint in big
    print "ulongint " & u
next
for each u as ulong in s
    print "single " & u
next
for each u as ulong in src
    print "walked " & u
next

'' What must stay as it is: a signed variable, and an unsigned element widened.
for each n as long in small
    print "long " & n
next
for each n as long in b
    print "from ubyte " & n
next
