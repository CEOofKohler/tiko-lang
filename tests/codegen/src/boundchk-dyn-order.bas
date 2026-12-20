'' An index that REDIMs the array it indexes. Every line is a correct program: fbc 1.10.1
'' prints the same with -exx and without.
type T
    f( any ) as long
end type
dim shared a( any ) as long
dim shared s( any ) as string
dim shared m( any, any ) as long
dim shared c3( any, any, any ) as long
dim shared t1 as T

function Grow( byval n as long ) as long
    redim preserve a( 0 to n )
    a( n ) = n * 10
    return n
end function

function GrowS( byval n as long ) as long
    redim preserve s( 0 to n )
    s( n ) = "s" & n
    return n
end function

function GrowM( byval i as long, byval k as long ) as long
    redim m( 0 to i, 1 to k )
    m( i, k ) = i * 1000 + k
    m( 0, k ) = k
    return k
end function

function Grow3( byval i as long, byval j as long, byval k as long ) as long
    redim c3( 0 to i, 0 to j, 0 to k )
    c3( 1, 2, k ) = 10200 + k
    c3( 0, 0, k ) = k
    return k
end function

function GrowF( byval n as long ) as long
    redim preserve t1.f( 0 to n )
    t1.f( n ) = n * 2
    return n
end function

function GrowP( b( ) as long, byval n as long ) as long
    redim preserve b( 0 to n )
    b( n ) = n + 1
    return n
end function

sub Bump( byref x as long )
    x += 1
end sub

sub Param( b( ) as long )
    print "param"; b( GrowP( b( ), 4 ) ); b( GrowP( b( ), 400000 ) )
end sub

print "read"; a( Grow( 3 ) ); a( Grow( 500000 ) )
a( Grow( 900000 ) ) = 7
print "write"; a( 900000 )
a( Grow( 1800000 ) ) += 1
print "op"; a( 1800000 )
Bump( a( Grow( 2800000 ) ) )
print "byref"; a( 2800000 )
dim as long ptr p = @a( Grow( 3800000 ) )
*p += 2
print "addr"; a( 3800000 )
print "string "; s( GrowS( 3 ) ); " "; s( GrowS( 300000 ) )
print "field"; t1.f( GrowF( 3 ) ); t1.f( GrowF( 400000 ) )
dim as T ptr tp = @t1
tp->f( GrowF( 800000 ) ) = 5
print "ptr"; t1.f( 800000 )
'' The LAST index dimensions it: index 0 is inside an undimensioned array's 0 to 0.
print "rank2"; m( 0, GrowM( 3, 4 ) ); m( 3, GrowM( 600, 700 ) ); m( GrowM( 900, 901 ) - 1, 901 )
'' The strides are read after the last index as well, so the new ones count.
print "rank3"; c3( 0, 0, Grow3( 2, 2, 2 ) ); c3( 1, 2, Grow3( 5, 9, 11 ) )
dim as long z( any )
Param( z( ) )
