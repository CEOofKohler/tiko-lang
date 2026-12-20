'' Three subscripts on an array of one dimension, which only run time can know: the middle
'' one has no bounds to be checked against.
sub Show( b( ) as long )
    print b( 1, 2, 3 )
end sub
dim as long a( any )
redim a( 0 to 9 )
Show( a( ) )
