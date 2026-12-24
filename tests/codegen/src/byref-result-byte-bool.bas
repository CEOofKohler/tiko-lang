'' A byref result of a boolean is a byte's, either way round; integers of one size are one type.
dim shared as boolean b = true
dim shared as byte y = 1
dim shared as ubyte ub = 1
dim shared as short sh = -1
function asbyte( ) byref as byte : return b : end function
function asbool( ) byref as boolean : return y : end function
function asubyte( ) byref as ubyte : function = y : end function
function asushort( ) byref as ushort : return sh : end function
type T : b as boolean = true : declare function m( ) byref as byte : declare operator cast( ) byref as byte : end type
function T.m( ) byref as byte : return b : end function
operator T.cast( ) byref as byte : return b : end operator
print asbyte( ); asubyte( ); asushort( ); " "; asbool( )
dim as T t1 : print t1.m( ); cbyte( t1 )
asbyte( ) = 0 : print b
