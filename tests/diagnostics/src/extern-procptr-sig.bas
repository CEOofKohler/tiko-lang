type cb as sub( a as integer )
extern a as sub( )
dim shared a as sub( i as integer )
extern b as sub( byval i as integer )
dim shared b as sub( byref i as integer )
extern c as function( ) as integer
dim shared c as function( ) byref as integer
extern d as sub( a as sub( ) )
dim shared d as sub( a as sub( b as long ) )
extern e as cb
dim shared e as sub( a as long )
extern f as sub( a as integer )
dim shared f as sub( b as integer = 5 )
type T
    x as integer
    static s as sub( )
end type
dim T.s as sub( i as integer )
extern x as cb
dim shared x as sub( b as integer )
extern y as function( ) byref as integer
dim shared y as function( ) byref as integer
