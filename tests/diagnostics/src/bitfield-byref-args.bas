'' A bitfield has no address, so no byref parameter takes one: fbc 1.10.1's error 58 on every
'' line marked 'no', measured 2026-12-20. The lines marked 'ok' are accepted by both.
type T
    b1 : 3 as long
    b2 : 5 as long
    bb : 1 as boolean
    n as uinteger
    declare sub m( )
end type

sub RI( byref x as uinteger )
    x = 2
end sub
sub RC( byref x as const uinteger )
end sub
sub RL( byref x as const long )
end sub
sub VU( byval x as uinteger )
end sub
sub R2( byval a as long, byref x as uinteger )
end sub
function FI( byref x as uinteger ) as long
    return 1
end function

sub T.m( )
    RI( b1 )                            '' no
    RI( this.b1 )                       '' no
    RI( (b1) )                          '' no
    RC b1                               '' no
    RI( b1 + 0 )                        '' ok
    RI( n )                             '' ok
end sub

dim shared v as T
dim pv as T ptr = @v
RI( v.b1 )                              '' no
RI( (v.b1) )                            '' no
RI( pv->b1 )                            '' no
RC( v.b1 )                              '' no
RL( (v.b1) )                            '' no
RI v.b2                                 '' no
R2( 1, v.b1 )                           '' no
print FI( v.b1 )                        '' no
RI( v.b1 + 0 )                          '' ok
RI( byval @v.n )                        '' ok
VU( v.b1 )                              '' ok

sub DF( byref x as const uinteger = v.b1 )
end sub
DF( )                                   '' no: the default is the bitfield
DF( 1 )                                 '' ok

'' The overload the types choose, and only then the refusal.
sub OV overload( byref x as uinteger )
end sub
sub OV( byval x as string )
end sub
sub OW overload( byref x as long )
end sub
sub OW( byval x as uinteger )
end sub
OV( v.b1 )                              '' no
OW( v.b1 )                              '' ok: 'byval as uinteger' is the better match

dim pf as sub( byref as uinteger ) = @RI
pf( v.b1 )                              '' no
pf( v.n )                               '' ok

dim as integer mx, my
getmouse mx, my                         '' ok
getmouse v.b1, v.b2                     '' no, twice
