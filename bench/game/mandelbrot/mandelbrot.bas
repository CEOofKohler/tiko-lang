'' mandelbrot: the Mandelbrot set as a 1-bit portable bitmap.

#include once "crt/stdio.bi"
#ifdef __FB_WIN32__
#include once "crt/io.bi"
#include once "crt/fcntl.bi"
_setmode( _fileno( stdout ), _O_BINARY )
#endif

dim as long n = iif( len( command( 1 ) ) > 0, valint( command( 1 ) ), 200 )
dim as long w = n, h = n
dim as long rowBytes = ( w + 7 ) \ 8
dim as ubyte ptr bitmap = allocate( rowBytes * h )
dim as long p = 0
for y as long = 0 to h - 1
    dim as double ci = 2.0 * y / h - 1.0
    dim as long byt = 0, bits = 0
    for x as long = 0 to w - 1
        dim as double cr = 2.0 * x / w - 1.5
        dim as double zr = 0.0, zi = 0.0, tr = 0.0, ti = 0.0
        dim as long i = 0
        do while i < 50 andalso tr + ti <= 4.0
            zi = ( zr + zr ) * zi + ci
            zr = tr - ti + cr
            tr = zr * zr
            ti = zi * zi
            i += 1
        loop
        byt = ( byt shl 1 ) or iif( tr + ti <= 4.0, 1, 0 )
        bits += 1
        if bits = 8 then
            bitmap[p] = byt
            p += 1
            byt = 0
            bits = 0
        end if
    next
    if bits > 0 then
        bitmap[p] = byt shl ( 8 - bits )
        p += 1
    end if
next
printf( !"P4\n%d %d\n", w, h )
fwrite( bitmap, 1, p, stdout )
deallocate( bitmap )
