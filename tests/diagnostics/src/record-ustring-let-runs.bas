type Z : x as long : declare operator let( s as zstring ptr ) : declare operator cast( ) as ustring : end type
operator Z.let( s as zstring ptr ) : print *s : end operator
operator Z.cast( ) as ustring : return "7" : end operator
dim as Z a : dim as ustring u = "ab" : dim as string g = "cd"
a = u + "x"
a = u + g
a = u & "x"
a = a + g
a += g
a &= g
