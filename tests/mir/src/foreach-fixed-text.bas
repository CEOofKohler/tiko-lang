'' FOR EACH over an array of fixed-length texts. By value the variable is a copy of the element;
'' fbc-modern 1.20 leaves it empty there and is right for 'byref', which prints the same here.
type Z8 as zstring * 8
type Rec
    as int32 n
    as string * 5 f( 1 )
    as wstring * 6 d( any )
end type
dim shared as const zstring * 8 cz( 2 ) = { "a", "bcd", "efghi" }

sub walk( a( ) as wstring * 8 )
    for each e in a : print str( e ); "/"; : next
    for each byref e in a : e &= "+" : next
end sub

sub spans( s as span( of Z8 ) )
    for each e in s : print e; "/"; : next
    for each byref e in s : e = "S" : next
end sub

sub leave( )
    static as ustring * 4 w( 1 ) = { "ab", "cd" }
    for each e in cz
        for each f in w
            if f = "cd" then continue for, for
            print e; str( f ); ",";
        next
    next
    for each e in cz
        if len( e ) = 3 then return
        print e
    next
end sub

dim as zstring * 8 z( 1 to 3 ) = { "a", "bcd", "efghi" }
dim as string * 6 s( 2 ) : s( 0 ) = "a" : s( 1 ) = "bcd" : s( 2 ) = "efghij"
dim as wstring * 8 w( 2 ) = { "a", "bcd", "efghi" }
dim as ustring * 8 u( 2 ) : u( 0 ) = "a" : u( 1 ) = "bcd" : u( 2 ) = "efghi"

'' by value: writing the variable leaves the array alone
for each e in z : e &= "x" : print e; len( e ); sizeof( e ); "|"; : next : print z( 2 )
for each e in s : mid( e, 1, 1 ) = "x" : print e; len( e ); "|"; : next : print s( 1 ); "|"
for each e in w : e &= "x" : print str( e ); len( e ); sizeof( e ) \ sizeof( wstring ); "|"; : next : print str( w( 1 ) )
for each e in u : e &= "x" : print str( e ); len( e ); "|"; : next : print str( u( 1 ) )

'' byref: writing it writes the element
for each byref e in z : e &= "x" : next : print z( 1 ); z( 2 ); z( 3 )
for each byref e in s : e = "<" & rtrim( e ) : next : print s( 0 ); s( 1 ); s( 2 )
for each byref e in w : e &= "x" : next : print str( w( 0 ) & w( 1 ) & w( 2 ) )
for each byref e as ustring * 8 in u : e &= "x" : next : print str( u( 0 ) & u( 1 ) & u( 2 ) )

'' a written type: the same, a string, and a wide one, which stops at a full 'string * N'
for each e as zstring * 8 in z : print e; "|"; : next
for each e as string in z : e &= "1234567" : print e; "|"; : next : print
for each e as wstring * 9 in s : print str( e ); "|"; : next
for each e as zstring * 4 in w : print e; "|"; : next : print

'' leaving early, and a loop in a loop
for each e in w
    if e = "ax" then continue for
    print str( e ); ";";
    exit for
next
leave( ) : print

'' dynamic, empty, a parameter, fields, slices
dim as wstring * 8 v( )
for each e in v : print "never" : next
redim v( 5 to 6 ) : v( 5 ) = "five" : v( 6 ) = "six"
walk( v( ) ) : walk( w( ) ) : print str( v( 6 ) ); str( w( 2 ) )
dim as Rec r : r.f( 0 ) = "p" : r.f( 1 ) = "qr"
redim r.d( 1 ) : r.d( 0 ) = "s" : r.d( 1 ) = "tu"
for each e in r.f : print e; "|"; : next
for each byref e in r.d : e &= "!" : print str( e ); "|"; : next : print str( r.d( 1 ) )
dim as Z8 g( 3 ) : g( 0 ) = "a" : g( 1 ) = "bcd" : g( 2 ) = "efghi" : g( 3 ) = "k"
spans( g( 1 to 2 ) )
for each e in g : print e; "/"; : next : print
