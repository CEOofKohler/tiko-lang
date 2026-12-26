'' A '{ ... }' for a record that holds a string: not an array, and no Add to call. It was TKO0994.
type T : s as string : n as long : end type
type V : t as T : end type
dim q as T = { "a" }
dim shared r as T = { "a", 5 }
static v1 as V = { "a" }
dim ok( 1 ) as T = { ( "a", 1 ), ( "b", 2 ) }
dim ok2 as T = ( "a", 1 )
