'' A shared dynamic array sized where it is declared (shareddyn-run.test): the bound is read at the
'' 'dim shared', after 'g = 5', as fbc does; a call as the bound; two dimensions over strings.

function Sq( byval n as long ) as long
    return n * n
end function
dim shared g as long = 3
g = 5
dim shared t( g ) as long
print ubound( t )
sub P( )
    print "P"; ubound( t )
end sub
P( )
dim shared w( 1 to g, 2 ) as string
print lbound( w ), ubound( w ), ubound( w, 2 )
dim shared q( Sq( 2 ) ) as long
print ubound( q )
redim q( 3 )
print ubound( q )
