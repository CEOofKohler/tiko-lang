'' '= any' BELONGS TO THE DECLARATION. fbc takes it there, with bounds or without, and refuses it on
'' a REDIM of an array that exists (its error 135, measured on fbc 1.10.1) -- where tiko dropped it
'' without a word when the REDIM had no type.
dim a( ) as ubyte
redim a( 0 to 9 ) = any
redim a( 0 to 9 ) as ubyte = any

'' Accepted.
dim b( ) as ubyte = any
dim c( any ) as ubyte = any
redim d( 0 to 9 ) as ubyte = any
redim b( 0 to 9 ) as ubyte
