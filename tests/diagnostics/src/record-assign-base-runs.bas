' A derived plain record assigned to a base: the bytes after the base stay as they were.
type DD_ as DD
type TT
    x as long
    y as long
    declare sub put( byref s as DD_ )
end type
type DD extends TT
    z as long
    w as long
end type
sub TT.put( byref s as DD )
    this = s
end sub
type Mid extends TT
    m as byte
end type
type Low extends Mid
    k( 9 ) as longint
end type
type Holder
    a as long
    t as TT
    b as long
    c as long
    declare sub take( byref s as const DD )
    declare property p( byval q as TT )
end type
sub Holder.take( byref s as const DD )
    this.t = s
end sub
property Holder.p( byval q as TT )
    this.t = q
end property
type Outer
    m as Mid
    b as long
    c as long
end type
sub copyTo( byref r as TT, byref s as const DD )
    r = s
end sub
function sliced( byref s as DD ) as TT
    return s
end function
function made( ) as DD
    dim as DD r
    r.x = 8
    r.z = 60
    r.w = 61
    return r
end function
dim shared as DD shared_
function lent( ) byref as DD
    return shared_
end function

#macro check( stmt )
    scope
        dim as Holder h
        h.a = 1 : h.b = 2 : h.c = 3
        dim as TT ptr p = @h.t
        dim byref as TT r = h.t
        stmt
        print h.a; h.t.x; h.b; h.c
    end scope
#endmacro

dim as DD e, e2, ae( 1 )
e.x = 5 : e.z = 50 : e.w = 51
e2.x = 6 : e2.z = 52 : e2.w = 53
ae( 1 ) = e
shared_ = e2
dim as const DD ce = e
dim as DD ptr pe = @ae( 1 )
check( h.t = e )
check( h.t = ce )
check( *p = e )
check( p[ 0 ] = ae( 1 ) )
check( r = *pe )
check( h.t = lent( ) )
check( h.t = iif( h.a = 1, e2, e ) )
check( h.take( e ) )
check( copyTo( h.t, e ) )
check( h.t.put( e ) )
check( h.p = e )
check( h.t = sliced( e ) )
check( with h : .t = e : end with )
' fbc 1.20 writes all of the result here, over b and c
check( h.t = made( ) )

' elements, static and dynamic
dim as long n = 3
dim as TT a( 3 )
redim as TT b( n )
for i as long = 0 to 3
    a( i ).x = 70 + i
    b( i ).x = 80 + i
next
a( 1 ) = e
b( 2 ) = e
for i as long = 0 to 3
    print a( i ).x; b( i ).x;
next
print

' a base in the middle of a chain
dim as Outer o
o.b = 2 : o.c = 3
dim as Low lo
lo.x = 5 : lo.m = 9
for i as long = 0 to 9
    lo.k( i ) = -1
next
o.m = lo
print o.m.x; o.m.m; o.b; o.c

' locals beside each other, and a source that is not changed either
scope
    dim as TT t1, t2, t3
    t1.x = 1 : t2.x = 2 : t3.x = 3
    t2 = e
    print t1.x; t2.x; t3.x; e.x; e.z
    t1 = e
    t3 = e
    print t1.x; t2.x; t3.x; e.x; e.z
end scope

' what was right before: initialised, by value, new, a list
type Listed
    a as long
    t as TT
    b as long
end type
sub byVal_( byval p as TT, byval n as long, byval q as TT, byval m as long )
    print p.x; n; q.x; m
end sub
scope
    dim as TT i1 = e, i2 = e, li( 2 ) = { e, e2, e }
    dim as Listed g
    g.a = 1 : g.b = 2 : g.t = e
    static as TT st
    static as long after = 9
    st = e
    print i1.x; i2.x; li( 0 ).x; li( 1 ).x; li( 2 ).x; g.a; g.t.x; g.b; st.x; after
    byVal_( e, 3, e2, 4 )
    dim as long m( 9 )
    for i as long = 0 to 9
        m( i ) = i
    next
    dim as any ptr room = @m( 2 )
    dim as TT ptr q = new( room ) TT( e )
    print q->x; m( 1 ); m( 4 ); m( 5 )
end scope
