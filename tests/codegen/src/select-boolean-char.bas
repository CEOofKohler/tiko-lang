'' 'case *z' over a boolean, and 'b = *z'.
dim as zstring * 4 zz
dim as zstring ptr z = @zz
dim as wstring * 4 ww
dim as wstring ptr w = @ww
dim as boolean b
dim as long c1( 3 ) = { 0, 1, 97, 255 }, c2( 3 ) = { 0, 1, 97, 65535 }
for k as long = 0 to 1
    b = (k = 1)
    for i as long = 0 to 3
        zz = chr( c1( i ) )
        select case b : case *z : print "Z"; : case else : print "e"; : end select
        select case b : case z[0] : print "Z"; : case else : print "e"; : end select
        print b = *z; *z <> b; " ";
        ww = wchr( c2( i ) )
        select case b : case *w : print "W"; : case else : print "e"; : end select
    next
    print
next
