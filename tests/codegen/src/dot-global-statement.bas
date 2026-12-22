'' A leading '.' outside a WITH, or '..' anywhere, reaches a library statement or procedure.
type T1
    as long a, print, width
    declare sub go( )
    declare sub close( byval n as long )
    declare sub deallocate( byval q as any ptr )
end type
sub T1.close( byval n as long )
    ..print "T1.close"; n
end sub
sub T1.deallocate( byval q as any ptr )
    .print "T1.deallocate"
end sub
sub T1.go( )
    dim as any ptr p = .allocate( 4 )
    .deallocate( p )                '' the runtime's, not the member
    .close 1
    close 5
    .print "go"
end sub

namespace N
    sub close( byval x as long )
        ..print "N.close"; x
    end sub
    sub deallocate( byval x as long )
        ..print "N.deallocate"; x
    end sub
    sub go( )
        close 6
        .close 6
        .deallocate 0
    end sub
end namespace

dim shared as long y = 3
type PT
    as long px, py
end type
dim shared as PT pnt
dim shared as long arr( 3 )
common c1 as long
const k = 8

dim as T1 u
u.go( )
N.go( )

if 0 then .print "a" else .print "b" : ..print "c"
with u
    .print = 6 : .width = 2 : .a = 1
    ..print .print; .width; .a; ..y
    .close( 9 )
    ..close
    for i as long = 1 to 2 : ..print i; : next
end with
.print
with .pnt
    .px = 11 : .py = 12
    ..print .px; ..pnt.py
end with

.open "dotglobal.tmp" for output as #1
.print #1, "line"
.write #1, 1, 2
.close #1
dim as string s
.open "dotglobal.tmp" for input as #1
.line input #1, s
..close #1
.kill "dotglobal.tmp"
print s

.data 4, 5
dim as long d
.read d
.print d; .y; .c1; .k
arr( 1 ) = 4
.erase arr
print arr( 1 )
.err = 0
.on error goto 0
dim as any ptr q = ..allocate( 4 )
..deallocate q
.setenviron "TIKODOT=1"
print .environ( "TIKODOT" )

using N
.close 5
.deallocate 0

print "done"
