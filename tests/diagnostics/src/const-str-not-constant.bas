'' A STRING CONSTANT INITIALISED FROM SOMETHING fbc DOES NOT FOLD -- its error 11, "Expected
'' constant", on each refused line. The folded forms below them are fine.
function f( ) as string
    return "q"
end function
dim shared s as string
const A = "ab" & string( 3, "0" )                   '' 11; H5 stage 2: computed while compiling
const B = space( 2 )                                '' 11; H5 stage 2: computed while compiling
const C = "x" + left( "abc", 2 )                    '' 11; H5 stage 2: computed while compiling
const D = ( ucase( "ab" ) )                         '' 11: one argument; H5 stage 2: computed
const E = hex( 255 ) & "h"                          '' 11; H5 stage 2: TKO1386 once computing runs
const G = "a" & f( )                                '' 11: the program's own function; H5 stage 2: computed
const H = s & "a"                                   '' 11: a variable
const I = mkd( 1 )                                  '' 11; H5 stage 2: TKO1386 once computing runs
const J = "ab" & str( 1 ) & chr( 65, 66 ) & wchr( 67 ) & lcase( "Q", 1 ) & ucase( "r", 1 )
const K = J & wstr( "w" )
print J, K
