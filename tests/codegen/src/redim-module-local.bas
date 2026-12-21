'' A REDIM in a procedure, where a module variable of the name is NOT shared -- which a
'' procedure cannot see -- and 'redim e( ... ) as T' then 'dim e' over a base's field in one
'' method. Every line below is fbc-modern 1.20's. fbc 1.10.1 agrees but refuses 'own' and 'base'
'' (147): there its module variable hid the member, its bug #985 (fbc's scopes/lookup-local-main-1).
dim d( any ) as long
dim k as long = 1
dim dm( any ) as string

type B
    e( any ) as long
    dm( any ) as long
end type

type T extends B
    d( any ) as long
    k( any ) as long
    declare sub Own( )
    declare sub Twice( )
    declare sub Base_( )
end type

'' The module's d is a local of the main procedure: the REDIM declares a local of its own.
sub Plain( )
    redim d( 0 to 2 ) as long
    d( 1 ) = 5
    print "plain " & ubound( d ) & " " & d( 1 )
end sub

'' The method's own field wins over the module variable: it is the one sized.
sub T.Own( )
    redim d( 0 to 3 ) as long
    redim k( 1 )
    print "own " & ubound( d ) & " " & ubound( this.d ) & " " & ubound( k ) & " " & ubound( this.k )
end sub

'' ...and so does a base's.
sub T.Base_( )
    redim dm( 0 to 2 )
    print "base " & ubound( dm ) & " " & ubound( base.dm )
end sub

'' The REDIM sizes the base's e; the DIM after it declares a local e.
sub T.Twice( )
    redim e( 2 ) as long
    e( 1 ) = 4
    dim e( any ) as string
    redim e( 5 )
    e( 5 ) = "x"
    print "twice " & ubound( e ) & " " & e( 5 ) & " " & ubound( this.e ) & " " & this.e( 1 )
end sub

Plain( )
Plain( )
print "module " & ubound( d ) & " " & k & " " & ubound( dm )
dim v as T
v.Own( )
v.Base_( )
v.Twice( )
print "after " & ubound( v.e ) & " " & v.e( 1 ) & " " & ubound( v.d ) & " " & ubound( dm )
