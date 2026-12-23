'' A FLOAT BOUND ROUNDS HALF TO EVEN AND IS A CONSTANT: a field's array was made dynamic by one, 72
'' bytes of descriptor where fbc has 3.
const KF = 2.5
type G
    x( 2.5 ) as byte
end type
type H
    x( KF * 3 ) as byte
    y( -1.5 to 2 ) as byte
end type
type J
    x( 5 / 2 ) as short
end type
dim a( 3.5 ) as long
static b( 1.5 to KF * 2 ) as long
dim shared c( sqr( 9 ) ) as long
print sizeof( G ); sizeof( H ); sizeof( J )
print ubound( a ); lbound( b ); ubound( b ); ubound( c )
