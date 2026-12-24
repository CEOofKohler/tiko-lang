'' A 'string * N' field that is full has no NUL after it. What reads a number, a file name, a
'' folder or a variable's name out of one uses its N characters, not the next field's too.
type Rec
    as string * 4 id
    as string * 4 qty
    as string * 4 flag
    as string * 4 more
    as zstring * 4 tail
end type

type Names
    as string * 8 a
    as string * 8 b
    as string * 8 lib_
    as string * 5 sym
    as string * 4 more
    as zstring * 4 tail
end type

function Have( byref n as const string ) as string
    dim as long f = freefile
    if open( n for input as #f ) <> 0 then return "no"
    close #f
    return "yes"
end function

dim as Rec r
r.id = "1234"
r.qty = "5678"
r.flag = "true"
r.more = "zzzz"

print "val=" & val( r.id ) & "."
print "valint=" & valint( r.id ) & "."
print "valuint=" & valuint( r.id ) & "."
print "vallng=" & vallng( r.id ) & "."
print "valulng=" & valulng( r.id ) & "."
print "cint=" & cint( r.id ) & "."
print "clng=" & clng( r.id ) & "."
print "culngint=" & culngint( r.id ) & "."
print "cdbl=" & cdbl( r.id ) & "."
print "cbool=" & iif( cbool( r.flag ), "yes", "no" ) & "."

'' The ones that were right: a field with room to spare, and the bytes as they lie.
r.id = "12"
print "short=" & valint( r.id ) & "."
r.id = "1234"
print "cvl=" & cvl( r.id ) & "."

'' The copy is given back: far more calls than there are temporary strings.
dim as longint total = 0
for i as long = 1 to 1000
    if (i > 0) andalso (valint( r.id ) = 1234) then total += clng( r.qty )
next
print "total=" & total & "."

dim as Names n
n.a = "fsct_a.1"
n.b = "fsct_b.1"
n.lib_ = "kernel32"
n.sym = "Sleep"
n.more = "zzzz"

dim as long res = kill( "fsct_b.1" )
res = rmdir( "fsct_b.1" )

dim as long f = freefile
open n.a for output as #f
print #f, "x"
close #f
name n.a as n.b
print "renamed: " & Have( "fsct_a.1" ) & " " & Have( "fsct_b.1" ) & "."
res = name( n.b, n.a )
print "name( )=" & res & " " & Have( "fsct_a.1" ) & "."
print "fields: " & n.a & " " & n.b & "."
res = kill( n.a )
print "kill=" & res & " " & Have( "fsct_a.1" ) & "."
res = mkdir( n.b )
print "mkdir=" & res & "."
res = rmdir( "fsct_b.1" )
print "rmdir=" & res & "."

setenviron "FSCTENV1=seen"
n.a = "FSCTENV1"
print "environ=" & environ( n.a ) & "."

#ifdef __FB_WIN32__
dim as any ptr h = dylibload( n.lib_ )
print "library: " & iif( h <> 0, "yes", "no" ) & "."
print "symbol: " & iif( dylibsymbol( h, n.sym ) <> 0, "yes", "no" ) & "."
dylibfree( h )
#endif
