'' The CVx functions over a wide text read its characters as bytes. tiko passed the wide pointer as a string and crashed.
const W = wchr( 97, 98, 99, 100, 101, 102, 103, 104 )
type C : n as long : declare operator cast( ) byref as const wstring : end type
operator C.cast( ) byref as const wstring : static as wstring * 9 s = "abcdefgh" : return s : end operator
dim as wstring * 9 q = "abcdefgh" : dim as wstring ptr p = @q : dim as ustring u = "uabcdefg" : dim as ustring * 8 g = "gabcdefg"
print cvl( q ); cvi( q ); cvshort( q ); cvlongint( q ); cvs( q ); cvd( q )
print cvl( W ); cvi( W ); cvshort( W ); cvlongint( W )
print cvl( *p ); cvi( *p ); cvshort( left( q, 2 ) ); cvl( wstr( 12345678 ) ); cvl( q & "z" )
print cvshort( u ); cvshort( g )
