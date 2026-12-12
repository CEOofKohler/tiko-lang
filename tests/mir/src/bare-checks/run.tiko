'' A bare compile of a .tiko file checks array bounds, naming the procedure (tests/mir/bare-checks-*.test).
sub Go( )
    dim as int32 a(0 to 3)
    dim as int32 n = valint( "7" )
    print a(n)
    print "past"
end sub
print "err"; __FB_ERR__
Go( )
