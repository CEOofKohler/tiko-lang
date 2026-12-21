'' reverse-complement: write the reverse complement of each DNA sequence.

#include once "crt/stdio.bi"
#include once "crt/string.bi"
#ifdef __FB_WIN32__
#include once "crt/io.bi"
#include once "crt/fcntl.bi"
#endif

const LINE_WIDTH = 60

function ReadAll( byval f as FILE ptr, byref length as uinteger ) as ubyte ptr
    dim as uinteger cap = 1 shl 20, n = 0
    dim as ubyte ptr buf = allocate( cap )
    do
        if n = cap then
            cap *= 2
            buf = reallocate( buf, cap )
        end if
        dim as uinteger got = fread( buf + n, 1, cap - n, f )
        if got = 0 then
            exit do
        end if
        n += got
    loop
    length = n
    return buf
end function

#ifdef __FB_WIN32__
_setmode( _fileno( stdin ), _O_BINARY )
_setmode( _fileno( stdout ), _O_BINARY )
#endif

dim as ubyte comp( 0 to 255 )
for i as long = 0 to 255
    comp( i ) = i
next
dim as string from_ = "ACBDGHKMNSRUTWVYacbdghkmnsrutwvy"
dim as string to_ = "TGVHCDMKNSYAAWBRTGVHCDMKNSYAAWBR"
for i as long = 0 to len( from_ ) - 1
    comp( from_[i] ) = to_[i]
next

dim as uinteger length
dim as ubyte ptr src = ReadAll( stdin, length )
dim as ubyte ptr sq = allocate( length + 1 )
dim as ubyte ptr dst = allocate( length + length \ LINE_WIDTH + 2 )
dim as uinteger o = 0, i = 0
do while i < length
    '' header line, copied as is
    dim as uinteger start = i
    do while i < length andalso src[i] <> 10
        i += 1
    loop
    memcpy( dst + o, src + start, i - start )
    o += i - start
    dst[o] = 10
    o += 1
    i += 1
    '' sequence lines up to the next header, newlines dropped
    dim as uinteger s = 0
    do while i < length andalso src[i] <> asc( ">" )
        if src[i] <> 10 then
            sq[s] = src[i]
            s += 1
        end if
        i += 1
    loop
    '' reversed and complemented, LINE_WIDTH to a line
    dim as long col = 0
    do while s > 0
        s -= 1
        dst[o] = comp( sq[s] )
        o += 1
        col += 1
        if col = LINE_WIDTH then
            dst[o] = 10
            o += 1
            col = 0
        end if
    loop
    if col > 0 then
        dst[o] = 10
        o += 1
    end if
loop
fwrite( dst, 1, o, stdout )
deallocate( src )
deallocate( sq )
deallocate( dst )
