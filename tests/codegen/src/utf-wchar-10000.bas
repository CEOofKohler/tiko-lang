'' UTFToWChar on UTF-8 text that holds U+10000, the first character past the 16-bit range: the
'' text after it is converted too. Each line is the count, the units, and the unit that ends them.
#include "utf_conv.bi"

function Units( byval w as any ptr, byval n as integer ) as string
    dim as string r
    for i as integer = 0 to n
        #ifdef TIKO_OS_WINDOWS
            r &= " " & hex( cptr( ushort ptr, w )[i] )
        #else
            r &= " " & hex( cptr( ulong ptr, w )[i] )       '' UTF-32
        #endif
    next
    return r
end function

'' The runtime allocates the result.
sub Show( byref what as string, byref bytes as string )
    dim as string b = bytes
    dim as integer n
    dim as wstring ptr w = UTFToWChar( UTF_ENCOD_UTF8, strptr( b ), 0, @n )
    print what; ":"; n; Units( w, n )
    deallocate( w )
end sub

Show( "in the middle", "a" & chr( &hF0, &h90, &h80, &h80 ) & "b" )
Show( "at the end", "ab" & chr( &hF0, &h90, &h80, &h80 ) )
Show( "twice", chr( &hF0, &h90, &h80, &h80, &hF0, &h90, &h80, &h80 ) & "c" )
Show( "the one after it", "a" & chr( &hF0, &h90, &h80, &h81 ) & "b" )

'' Into the caller's buffer, eight units long.
dim as wstring * 8 room
dim as string b = "a" & chr( &hF0, &h90, &h80, &h80 ) & "b"
dim as integer n = 8
dim as wstring ptr filled = UTFToWChar( UTF_ENCOD_UTF8, strptr( b ), @room, @n )
print "into a buffer:"; n; Units( filled, n )
