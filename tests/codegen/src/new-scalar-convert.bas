'' 'new T( v )' converts from v's own type: a UBYTE 200 is 200 and a boolean is -1.
dim as ubyte ub = 200 : dim as boolean b = true : dim as long l = -1
print *new integer( ub ); *new long( b ); *new long( true ); *new uinteger( l ); *new longint( ub ); *new double( b ); *new short( l )
