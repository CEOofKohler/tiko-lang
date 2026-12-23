'' '#if sizeof( x )' WITH NO SIZE TO GIVE is an error, never a guess.
#if sizeof( later ) = 4
#endif
dim later as long, s as string
sub F0( )
end sub
#if sizeof( F0 ) = 0
#endif
#if len( s ) = 0
#endif
#if sizeof( later.nofield ) = 4
#endif
#if sizeof( later ) = 4
#print FOUR
#endif
