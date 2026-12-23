'' 'len' AND 'sizeof' OVER A NAME WITH AN 'operator len' IN THE PROGRAM, which is one type's: an enum,
'' a type, a bitfield and a builtin stay the intrinsic's. And a TYPE'S NAME IS THE TYPE though a
'' variable has it, 't' over 'dim t as T'; '(t)' is the variable.
type T
    n as long
end type
operator len( byref x as T ) as integer
    return 9
end operator
enum E
    k = 1
end enum
type R
    a as byte
    b : 3 as long
    c : 9 as long
    d as long
    z as zstring * 5
    s as string
end type
type R2
    b : 20 as long
    c : 9 as long
    d as short
    f : 3 as long
end type
dim t as T, x as T, y as R, r as R, px as T ptr = @x
y.z = "ab" : r.z = "abc" : r.s = "abcd"
print "oplen"; len( x ); len( *px ); len( px ); len( T ); len( t ); len( (t) ); sizeof( x )
print "enum"; len( E ); sizeof( E ); len( k ); len( E.k )
print "bits"; len( y.b ); sizeof( y.b ); len( y.b + 1 ); len( R.b ); sizeof( R.b ); len( r.b ); sizeof( r.c )
print "units"; len( R2.b ); len( R2.c ); len( R2.f )
print "fields"; len( y.z ); len( r.z ); len( (r.z) ); len( r.s ); len( (r.s) ); len( r.d )
const CB = len( R.b ), CE = len( E ), CT = len( T )
print "const"; CB; CE; CT

'' Nearer than the type, the value is meant.
type U
    n as integer
end type
namespace NS
    dim shared u as short
    sub go( )
        print "namespace"; len( u ); sizeof( u )
        dim u as byte
        print "local"; len( u ); sizeof( u )
    end sub
end namespace
NS.go( )
sub plain( )
    dim u as short
    print "plain"; len( u ); sizeof( u ); len( (u) )
end sub
plain( )
