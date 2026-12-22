'' A boolean whose byte is neither 0 nor 1, read through 'cptr' and 'peek'.
#macro show( e )
    scope
    select case e : case true : print "T "; : case false : print "F "; : case else : print "E "; : end select
    print iif( e, "y", "n" ); (e) = true; cint( e )
    end scope
#endmacro
dim as long v
dim as ubyte u = 255
dim as byte sb = -1
dim as boolean b
dim as boolean ptr pb = cptr( boolean ptr, @v )
for i as long = 0 to 2
    v = iif( i = 0, 0, iif( i = 1, 1, 5 ) )
    select case *cptr( boolean ptr, @v ) : case true : print "T "; : case false : print "F "; : case else : print "E "; : end select
    select case peek( boolean, @v ) : case true : print "T "; : case false : print "F "; : case else : print "E "; : end select
    select case *pb : case true : print "T "; : case false : print "F "; : case else : print "E "; : end select
    if *cptr( boolean ptr, @v ) then print "if "; else print "no ";
    b = *cptr( boolean ptr, @v )
    print b; " "; peek( boolean, @v )
next
v = -1
select case *cptr( boolean ptr, @v ) : case true : print "T" : case else : print "E" : end select
select case *cptr( boolean ptr, @u ) : case true : print "T" : case else : print "E" : end select
select case *cptr( boolean ptr, @sb ) : case true : print "T" : case else : print "E" : end select
v = 1
select case as const *cptr( boolean ptr, @v ) : case true : print "T" : case else : print "E" : end select
v = 5
select case *cptr( boolean ptr, @v ) : case 5 : print "five" : case else : print "E" : end select
b = true
select case b : case true : print "T" : case else : print "E" : end select
select case b : case -1 : print "-1" : case else : print "E" : end select
