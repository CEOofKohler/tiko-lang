'' A NARROW CHAIN OF THREE OR MORE TERMS FREES ITS TEXT when its first two terms are empty.
'' fb_StrConcat of two empty strings returns a descriptor the runtime has not marked a
'' temporary; appending the third term to it made an ordinary string no reader frees, so
'' 'o &= iif( len( o ) > 0, ",", "" ) & x' lost the text of x once per list. fbc concatenates
'' each term into a fresh temporary. Each form below ran 500 times over 200,000 bytes and grew
'' the process by 106 MB or more; fixed, by 2 MB at most. The last form leaked with no term
'' empty: its chain was built by appending alone.

#ifdef TIKO_OS_WINDOWS
type PMC
    as uint32 cb, faults
    as uinteger sizes(0 to 8)     '' sizes(7) is PagefileUsage's successor, PrivateUsage
end type
extern "windows" lib "kernel32"
    declare function GetCurrentProcess( ) as any ptr
    declare function K32GetProcessMemoryInfo( byval h as any ptr, byval p as PMC ptr, byval cb as uint32 ) as int32
end extern
function MemMB( ) as int64
    dim as PMC m
    m.cb = sizeof( PMC )
    K32GetProcessMemoryInfo( GetCurrentProcess( ), @m, sizeof( PMC ) )
    return m.sizes(7) \ 1048576
end function
#else
function MemMB( ) as int64
    dim as int32 f = freefile( )
    dim as string l
    open "/proc/self/statm" for input as #f
    line input #f, l
    close #f
    return clngint( mid( l, instr( l, " " ) + 1 ) ) * 4 \ 1024
end function
#endif

function Copy( byref s as const string ) as string
    return s
end function

function One( byval form as int32, byref x as const string ) as int64
    dim as string o, e
    dim as ustring u
    dim as string * 9 z
    select case form
    case 1 : o &= iif( len( o ) > 0, ",", "" ) & x
    case 2 : o = o & iif( len( o ) > 0, ",", "" ) & x
    case 3 : o = e & o & x
    case 4 : return len( o & e & x )
    case 5 : return len( e & e & e & x & "z" )
    case 6 : if (e & e & x) = "q" then return 1
    case 7 : o = left( e & e & x, 5 )
    case 8 : z = e & e & x : return len( z )
    case 9 : u &= e & e & x : return len( u )
    case 10 : o = "a" : z &= Copy( "b" ) & o & Copy( x ) : return len( z )
    end select
    return len( o )
end function

dim as string big = string( 200000, "x" )
for form as int32 = 1 to 10
    dim as int64 n, before = MemMB( )
    for i as int32 = 1 to 500 : n += One( form, big ) : next
    dim as int64 grew = MemMB( ) - before
    print "form"; form; n;
    if grew > 20 then print " grew"; grew; " MB" else print " flat"
next
