type TA : x as long : declare operator let( s as string ) : declare operator cast( ) as string : end type
operator TA.let( s as string ) : this.x = val( s ) : end operator
operator TA.cast( ) as string : return str( this.x ) : end operator
type OO : y as long : declare operator cast( ) as string : end type
operator OO.cast( ) as string : return "7" : end operator
type NN : x as long : declare operator let( byref n as long ) : end type
operator NN.let( byref n as long ) : this.x = n : end operator
sub f1( byref d as TA, byref q as const OO ) : d = q : end sub
sub f2( byref d as const TA, byref q as const TA ) : d = q : end sub
sub f3( byref d as TA, byref q as const string ) : d = q : end sub
sub f4( byref d as NN, byref q as const long ) : d = q : end sub
