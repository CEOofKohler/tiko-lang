'' 'with T' over a TYPE'S NAME constructs one object, and every '.f' in the body is that object's:
'' fbc 1.10.1 prints this output. tiko constructed one per '.f', so the write was lost.
type T
    n as integer
    declare constructor( )
    declare destructor( )
end type
constructor T( )
    print "ctor"
    n = 4
end constructor
destructor T( )
    print "dtor"
end destructor
with T
    .n += 3
    print .n
    with T
        .n = 20
        print .n
    end with
    print .n
end with
print "end"
