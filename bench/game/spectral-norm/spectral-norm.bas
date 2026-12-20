'' spectral-norm: the spectral norm of an infinite matrix, by the power method.

#include once "crt/stdio.bi"
#ifdef __FB_WIN32__
#include once "crt/io.bi"
#include once "crt/fcntl.bi"
#endif

function A( byval i as long, byval j as long ) as double
    return 1.0 / ( ( i + j ) * ( i + j + 1 ) \ 2 + i + 1 )
end function

sub MultAv( byval n as long, v( ) as double, av( ) as double )
    for i as long = 0 to n - 1
        dim as double sum = 0.0
        for j as long = 0 to n - 1
            sum += A( i, j ) * v( j )
        next
        av( i ) = sum
    next
end sub

sub MultAtv( byval n as long, v( ) as double, atv( ) as double )
    for i as long = 0 to n - 1
        dim as double sum = 0.0
        for j as long = 0 to n - 1
            sum += A( j, i ) * v( j )
        next
        atv( i ) = sum
    next
end sub

sub MultAtAv( byval n as long, v( ) as double, atav( ) as double, tmp( ) as double )
    MultAv( n, v( ), tmp( ) )
    MultAtv( n, tmp( ), atav( ) )
end sub

#ifdef __FB_WIN32__
_setmode( _fileno( stdout ), _O_BINARY )
#endif

dim as long n = iif( len( command( 1 ) ) > 0, valint( command( 1 ) ), 100 )
dim as double u( 0 to n - 1 ), v( 0 to n - 1 ), tmp( 0 to n - 1 )
for i as long = 0 to n - 1
    u( i ) = 1.0
next
for i as long = 1 to 10
    MultAtAv( n, u( ), v( ), tmp( ) )
    MultAtAv( n, v( ), u( ), tmp( ) )
next
dim as double vBv = 0.0, vv = 0.0
for i as long = 0 to n - 1
    vBv += u( i ) * v( i )
    vv += v( i ) * v( i )
next
printf( !"%.9f\n", sqr( vBv / vv ) )
