namespace M
 function peek( byval a as long, byval b as long ) as long : return a + b : end function
 sub poke( byval a as long, byval b as long, byval c as long ) : print a + b + c : end sub
 sub go( )
  dim as long T = 4
  print peek( T, 5 )
  poke T, 5, 6
 end sub
end namespace
M.go( )
