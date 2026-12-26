'' FOR EACH over an iterator whose Value( ) is 'byref as zstring' or 'byref as wstring'.
#macro makeText( T, It, Co )
type It
    as int32 i
    as T ptr p
    declare function IsValid( ) as boolean
    declare function Value( ) byref as T
    declare sub MoveNext( )
end type
function It.IsValid( ) as boolean
    return i < 3
end function
function It.Value( ) byref as T
    return *( p + i * 8 )
end function
sub It.MoveNext( )
    i += 1
end sub
type Co
    as T * 8 d( 2 )
    declare function GetIterator( ) as It
end type
function Co.GetIterator( ) as It
    dim as It r
    r.p = @d( 0 )
    return r
end function
#endmacro
makeText( zstring, ItZ, CoZ )
makeText( wstring, ItW, CoW )
dim as CoZ z : z.d( 0 ) = "one" : z.d( 1 ) = "two" : z.d( 2 ) = "three"
dim as CoW w : w.d( 0 ) = "one" : w.d( 1 ) = "two" : w.d( 2 ) = "three"

for each byref e in z : print e; len( e ); "|"; : next : print
for each byref e in w : print str( e ); len( e ); "|"; : next : print
for each e as string in z : e &= "+" : print e; : next : print
for each e as string in w : e &= "+" : print e; : next : print
for each e as ustring in z : print str( e ); "|"; : next
for each e as ustring in w : print str( e ); "|"; : next : print
for each byref e in z
    if e = "two" then continue for
    if len( e ) > 4 then exit for
    e = "z"
next
for each byref e in w : e &= "!" : next
print z.d( 0 ); z.d( 1 ); z.d( 2 ); str( w.d( 0 ) & w.d( 2 ) )

'' tiko only: fbc-modern 1.20 leaves these variables empty
for each e in z : e &= "-long" : print e; "|"; : next : print z.d( 1 )
for each e as zstring * 4 in z : print e; "|"; : next
for each e as wstring * 9 in w : print str( e ); "|"; : next : print
