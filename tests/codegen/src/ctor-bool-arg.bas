'' A boolean or a comparison given to a constructor's numeric parameter is -1, whichever way the
'' constructor is reached. It was 1, and a comparison did not compile.
#macro mk( NM, T )
type NM
	v as T
	declare constructor( )
	declare constructor( byval x as T )
	declare operator let( byval x as T )
	declare property p( byval i as T ) as double
	declare sub s( byval x as T )
end type
constructor NM( ) : end constructor
constructor NM( byval x as T ) : v = x : end constructor
operator NM.let( byval x as T ) : v = x : end operator
property NM.p( byval i as T ) as double : return i : end property
sub NM.s( byval x as T ) : v = x : end sub
operator +( byref a as NM, byval x as T ) as double : return x : end operator
#endmacro
mk( TB, byte ) : mk( TU, ubyte ) : mk( TS, short ) : mk( TL, long ) : mk( TI, integer )
mk( TX, ulongint ) : mk( TF, single ) : mk( TD, double )
type HB : f as boolean : end type
dim shared k as boolean = true, n as long = 5
dim shared h as HB
h.f = true
function fb( ) as boolean : return true : end function
#macro go( NM )
scope
	dim a as NM = NM( k ), b as NM = k, c as NM = NM( n > 2 ), d as NM = type( k ), e as NM = type<NM>( h.f )
	dim g( 0 to 1 ) as NM = { NM( k ), NM( fb( ) ) }
	dim q as NM ptr = new NM( n = 5 )
	dim z as NM
	print #NM; a.v; b.v; c.v; d.v; e.v; g( 0 ).v; g( 1 ).v; q->v;
	z = k : print z.v;
	z.s( n > 2 ) : print z.v; z.p( k ); z + k; z + ( n > 2 ); type<NM>( k ).v
	delete q
end scope
#endmacro
go( TB ) : go( TU ) : go( TS ) : go( TL ) : go( TI ) : go( TX ) : go( TF ) : go( TD )
'' Neither is an ulong's sign extended, nor a large double held to a longint.
type TLI : v as longint : declare constructor( byval x as longint ) : end type
constructor TLI( byval x as longint ) : v = x : end constructor
dim u as ulong = 4000000000, w as double = 1e19
print TLI( u ).v; TX( w ).v
'' A field's default that calls something is one argument, and a static one's too.
type FD : a as TL = cint( k ) : b as TL = n : c as TL = TL( k ) : end type
dim fd1 as FD
print fd1.a.v; fd1.b.v; fd1.c.v; type<long>( k )
