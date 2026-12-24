'' '#assert' over a 'cast': the value is the narrowed one, by a keyword's type or a typedef's.
type Small as ubyte
type Code as long
const E = cast( Code, &h80004005 )

#assert cast( ubyte, -1 ) = 255
#assert cast( long, &hFFFFFFFF ) = -1
#assert cast( Small, 300 ) = 44
#assert cast( Code, &h80004005 ) < 0
#assert E < 0
#assert cast( long, 2.5 ) = 2

#assert cast( ubyte, -1 ) = -1
#assert cast( Small, 300 ) = 300
