'' See ../punned-place-run.test.
dim shared as ubyte ptr bytes
sub show( byval p as any ptr, byval n as integer )
	bytes = p
	for k as integer = 0 to n - 1 : print hex( bytes[ k ], 2 ); : next
	print " ";
end sub
type U : pad as byte : f as integer : s as string : z as zstring * 8 : end type
#macro pun( X_, W_, V_ )
	scope
		*cptr( W_ ptr, @X_ ) = V_ : show @X_, sizeof( X_ )
		*cast( W_ ptr, @X_ ) += 2 : show @X_, sizeof( X_ )
		cptr( W_ ptr, @X_ )[ 0 ] = 9 : show @X_, sizeof( X_ )
		dim as W_ j = 3
		swap *cptr( W_ ptr, @X_ ), j : print j; " "; : show @X_, sizeof( X_ )
		swap j, *cptr( W_ ptr, @X_ ) : print j; " "; *cptr( W_ ptr, @X_ )
	end scope
#endmacro
sub loc_ushort( byval p as ushort )
	dim as ushort x = 100 : static as ushort st = 100
	print "ushort byte" : pun( x, byte, 7 ) : pun( st, byte, 7 ) : pun( p, byte, 7 )
end sub
loc_ushort( 100 )
sub loc_long( byval p as long )
	dim as long x = 100 : static as long st = 100
	print "long byte" : pun( x, byte, 7 ) : pun( st, byte, 7 ) : pun( p, byte, 7 )
	print "long ushort" : pun( x, ushort, 7 ) : pun( st, ushort, 7 ) : pun( p, ushort, 7 )
	print "long single" : pun( x, single, 7 ) : pun( st, single, 7 ) : pun( p, single, 7 )
end sub
loc_long( 100 )
sub loc_single( byval p as single )
	dim as single x = 100 : static as single st = 100
	print "single byte" : pun( x, byte, 7 ) : pun( st, byte, 7 ) : pun( p, byte, 7 )
	print "single ushort" : pun( x, ushort, 7 ) : pun( st, ushort, 7 ) : pun( p, ushort, 7 )
	print "single long" : pun( x, long, 7 ) : pun( st, long, 7 ) : pun( p, long, 7 )
end sub
loc_single( 100 )
sub loc_integer( byval p as integer )
	dim as integer x = 100 : static as integer st = 100
	print "integer byte" : pun( x, byte, 7 ) : pun( st, byte, 7 ) : pun( p, byte, 7 )
	print "integer ushort" : pun( x, ushort, 7 ) : pun( st, ushort, 7 ) : pun( p, ushort, 7 )
	print "integer long" : pun( x, long, 7 ) : pun( st, long, 7 ) : pun( p, long, 7 )
	print "integer ulongint" : pun( x, ulongint, 7 ) : pun( st, ulongint, 7 ) : pun( p, ulongint, 7 )
	print "integer double" : pun( x, double, 7 ) : pun( st, double, 7 ) : pun( p, double, 7 )
end sub
loc_integer( 100 )
sub loc_ulongint( byval p as ulongint )
	dim as ulongint x = 100 : static as ulongint st = 100
	print "ulongint byte" : pun( x, byte, 7 ) : pun( st, byte, 7 ) : pun( p, byte, 7 )
	print "ulongint ushort" : pun( x, ushort, 7 ) : pun( st, ushort, 7 ) : pun( p, ushort, 7 )
	print "ulongint long" : pun( x, long, 7 ) : pun( st, long, 7 ) : pun( p, long, 7 )
	print "ulongint integer" : pun( x, integer, 7 ) : pun( st, integer, 7 ) : pun( p, integer, 7 )
	print "ulongint double" : pun( x, double, 7 ) : pun( st, double, 7 ) : pun( p, double, 7 )
end sub
loc_ulongint( 100 )
sub loc_double( byval p as double )
	dim as double x = 100 : static as double st = 100
	print "double byte" : pun( x, byte, 7 ) : pun( st, byte, 7 ) : pun( p, byte, 7 )
	print "double ushort" : pun( x, ushort, 7 ) : pun( st, ushort, 7 ) : pun( p, ushort, 7 )
	print "double long" : pun( x, long, 7 ) : pun( st, long, 7 ) : pun( p, long, 7 )
	print "double single" : pun( x, single, 7 ) : pun( st, single, 7 ) : pun( p, single, 7 )
	print "double integer" : pun( x, integer, 7 ) : pun( st, integer, 7 ) : pun( p, integer, 7 )
	print "double ulongint" : pun( x, ulongint, 7 ) : pun( st, ulongint, 7 ) : pun( p, ulongint, 7 )
end sub
loc_double( 100 )
dim shared as integer gi = -1
*cptr( single ptr, @gi ) = 7.5 : show @gi, 8 : print *cptr( single ptr, @gi ) : gi = -1
pun( gi, long, 7 )
dim as U u : u.f = -1 : u.s = "abc" : u.z = "abc"
pun( u.f, short, 7 )
dim as integer a( 1 ) = { -1, -1 }
pun( a( 1 ), ubyte, 7 ) : print a( 0 )
poke long, @gi, -2 : print peek( long, @gi )
dim as string s = "abc"
print *cptr( zstring ptr, *cptr( any ptr ptr, @s ) ); *cptr( string ptr, @s )
*cptr( string ptr, @s ) += "d" : *cptr( string ptr, @u.s ) = "xyz" : *cptr( ubyte ptr, @u.z ) = 90 : print s; u.s; u.z
dim as string t = "t" : swap *cptr( string ptr, @s ), t : print s; t
dim as boolean b = true : print *cptr( byte ptr, @b ) : *cptr( byte ptr, @b ) = 0 : print b
