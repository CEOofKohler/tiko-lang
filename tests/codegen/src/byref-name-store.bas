type T : a as long : b as long : declare sub m( ) : end type
sub T.m( ) : print "m"; : end sub
type R : a as long : s as string : v( 3 ) as long : end type
dim shared g as T, h as R, x as long = 1, n as long
function f( ) byref as T : n += 1 : return g : end function
function fr( ) byref as R : n += 1 : return h : end function
sub inc_( byref v as long ) : v += 10 : end sub
f.a = 3 : print g.a; n
f.a += 1 : f.b = 9 : print g.a; g.b; n
inc_( f.b ) : swap f.a, f.b : print g.a; g.b; n
fr.a = 7 : fr.s = "ab" : fr.s &= "c" : fr.v( 2 ) = 8 : print h.a; " "; h.s; h.v( 2 ); n
'' ...AND IN ITS OWN BODY, WHERE ONLY A BARE 'f = v' IS THE RESULT
function k( ) byref as long
  print "c"; : if x < 3 then : x += 1 : k += 1 : end if : return x
end function
print k( ); x
function o( ) byref as T
  n += 1
  if n < 3 then o.a = 30
  if n < 3 then o.a += 1
  return g
end function
n = 0 : o( ).b = 5 : print g.a; g.b; n
function p( ) as T ptr
  static z as T
  n += 1 : if n > 2 then return @z
  p->a = 3 : p->b += 4
  return @z
end function
n = 0 : print p( )->a; p( )->b; n
