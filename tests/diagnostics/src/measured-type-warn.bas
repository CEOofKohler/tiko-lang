type R : a as long : b as longint : end type
type S : r as byte : end type
type al as short
sub vars( byval r as byte )
  print sizeof( r )
  scope : dim r as string : print len( r ) : end scope
  for r as long = 1 to 1 : print sizeof( r ) : next
  scope : const R = 5 : print sizeof( r ) : end scope
  scope : dim al as byte : print sizeof( al ) : end scope
  scope : static r as long
    #if sizeof( r ) = 16
      print "type"
    #endif
  end scope
end sub
vars( 1 )
'' NONE OF THESE:
sub none( )
  scope : dim r as R, a( 1 ) as R : print sizeof( r ) : end scope
  scope : dim r( 1 ) as R : print sizeof( r ) : end scope
  scope : dim s as S, r as long : print sizeof( s.r ), sizeof( (r) ), len( ( r ) ), sizeof( r + 0 ) : end scope
end sub
none( )
