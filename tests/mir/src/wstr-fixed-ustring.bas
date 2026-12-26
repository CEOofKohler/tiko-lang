'' 'wstr' of a 'ustring * N', and the CVx functions of a ustring: tiko's own, fbc 1.20 refuses both (error 24 and 58).
'' Each does what the same call over 'str( u )' does. All were TKO0994, or read UTF-16 as narrow text.
dim as ustring * 8 g = "gabcdefg" : dim as ustring u = "uabcdefg" : dim as wstring * 9 q = "abcdefgh"
type T : f as ustring * 4 : end type : dim as T t1 : t1.f = "wxyz"
function k( byref s as const string ) as string : return s : end function
print str( wstr( g ) ); len( wstr( g ) ); str( wstr( g ) & "x" ); str( wstr( t1.f ) ); str( wstr( ( g ) ) ); str( wstr( g & "" ) )
g = wstr( g ) : print g
dim as string s = wstr( g ) : print s
dim as wstring * 9 w = wstr( g ) : print str( w )
select case wstr( g ) : case "gabcdef" : print "y" : case else : print "n" : end select
if wstr( g ) = str( g ) then print "eq"
print k( wstr( g ) ); str( left( wstr( g ), 3 ) ); str( wstr( iif( len( u ), g, g ) ) )
print str( wstr( u ) ); sizeof( wstr( g ) )

print cvl( g ); cvl( str( g ) ); cvl( u ); cvl( str( u ) ); cvi( g ); cvi( str( g ) ); cvlongint( u ); cvs( g ); cvs( str( g ) ); cvd( u ); cvd( str( u ) ); cvshort( u & "x" ); cvl( u & "x" )
