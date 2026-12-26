'' A 'var' has no length to give a wide text: fbc's error 24 at each.
dim as wstring * 5 w = "ab" : dim as wstring ptr p = @w
var a = *p
var b = w, n = 1
var c = p[0]
scope
    var d = wstr( "x" )
end scope
'' these are fine
var byref r = w
var s = str( w ), t = *cast( zstring ptr, @"ab" ), l = len( *p )
'' and a loop's copy of a 'byref as wstring' element: fbc takes it and leaves it empty
type It
    as int32 i
    as wstring ptr q
    declare function IsValid( ) as boolean
    declare function Value( ) byref as wstring
    declare sub MoveNext( )
end type
type Co
    as int32 x
    declare function GetIterator( ) as It
end type
dim as Co k
for each e in k : next
for each byref e in k : next
