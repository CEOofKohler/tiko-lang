'' A capture names what the same name would name as an expression there: not a module
'' variable that is not SHARED from inside a procedure, not a local declared further down.
dim as long total = 5
dim shared as long hits = 6
sub Show( )
    var a = sub[ byval total ]( )
        print 1
    end sub
    var b = sub[ byref later ]( )
        print 2
    end sub
    dim as long later = 1
    var c = sub[ byval hits, byref later ]( )
        print hits; later
    end sub
    c( )
end sub
Show( )
var d = sub[ byref total ]( )
    total += 1
end sub
d( )
