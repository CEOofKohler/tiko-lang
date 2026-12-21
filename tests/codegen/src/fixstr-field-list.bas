'' Fixed-length strings in field lists: an array of 'zstring * N', 'string * N' or 'wstring * N',
'' and a 'string * N' field first in 'new' and 'base( )'. Each stopped on TKO0994.
'' 'string * N' pads with spaces in tiko and with NULs in fbc 1.10.1, so it is printed trimmed of both.
type ZA : z( 0 to 1 ) as zstring * 4 : y as long : end type
type SA : z( 0 to 1 ) as string * 4 : y as long : end type
type WA : z( 0 to 1 ) as wstring * 4 : y as long : end type
type FS : s as string * 6 : fx( 0 to 1 ) as long : end type
type D extends FS
	w as long
	declare constructor( byval k as long )
end type
constructor D( byval k as long )
	base( "abc", { k, 4 } )
	w = 3
end constructor
type DZ extends ZA
	w as long
	declare constructor( )
end type
constructor DZ( )
	base( { "p", "qq" }, 9 )
	w = 2
end constructor

function T_( byref s as string ) as string
	return "[" & rtrim( s, any chr( 0 ) & " " ) & "]"
end function

dim shared k as long = 6
static shared sz as ZA = ( { "s1", "s2" }, 4 )

sub go( )
	dim a as ZA = ( { "ab", "cd" }, 5 )
	print "dz "; a.z( 0 ); "|"; a.z( 1 ); "|"; a.y
	dim b as ZA = type<ZA>( { "ef", "gh" }, 6 )
	print "tz "; b.z( 0 ); "|"; b.z( 1 ); "|"; b.y
	dim pz as ZA ptr = new ZA( { "ij", "kl" }, 7 )
	print "nz "; pz->z( 0 ); "|"; pz->z( 1 ); "|"; pz->y
	delete pz
	dim c as SA = ( { "ab", "cd" }, 5 )
	print "ds "; T_( c.z( 0 ) ); T_( c.z( 1 ) ); c.y
	dim ps as SA ptr = new SA( { "mn" }, 8 )
	print "ns "; T_( ps->z( 0 ) ); T_( ps->z( 1 ) ); ps->y
	delete ps
	dim w as WA = type<WA>( { "w1", "w2" }, 9 )
	dim as string w0 = w.z( 0 ), w1 = w.z( 1 )
	print "tw "; w0; "|"; w1; "|"; w.y
	dim pf as FS ptr = new FS( "abc", { k, 4 } )
	print "nf "; T_( pf->s ); pf->fx( 0 ); pf->fx( 1 )
	delete pf
	dim f as FS = ( "xyz", { 1, k } )
	print "df "; T_( f.s ); f.fx( 0 ); f.fx( 1 )
	dim g as D = D( 6 )
	print "bf "; T_( g.s ); g.fx( 0 ); g.fx( 1 ); g.w
	dim e as DZ
	print "bz "; e.z( 0 ); "|"; e.z( 1 ); "|"; e.y; e.w
end sub
go( )
print "sz "; sz.z( 0 ); "|"; sz.z( 1 ); "|"; sz.y
