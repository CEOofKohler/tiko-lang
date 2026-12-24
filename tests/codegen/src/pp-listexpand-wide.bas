'' Each call prints how many arguments it was given. See pp-listexpand-wide-run.test.
#macro TWO( args... )
    print "two of"; __FB_ARG_COUNT__( args )
#endmacro
#macro WIDE( args... )
    print "wide of"; __FB_ARG_COUNT__( args )
#endmacro
#macro NEGATIVE( args... )
    print "negative of"; __FB_ARG_COUNT__( args )
#endmacro
__FB_ARG_LISTEXPAND__( TWO, 2, 1, 2, 3, 4 )
__FB_ARG_LISTEXPAND__( WIDE, 4294967297, 1, 2, 3 )
__FB_ARG_LISTEXPAND__( NEGATIVE, -4294967297, 1, 2, 3 )
print "end"
