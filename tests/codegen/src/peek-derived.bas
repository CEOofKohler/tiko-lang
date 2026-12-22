type Obj1 extends object : i as integer : end type
type Base1 : a as integer : end type
type Der1 extends Base1 : j as integer : end type
type Der2 extends Obj1 : j as integer : end type
type Plain1 : z as integer : w as integer : end type
dim as Obj1 o : o.i = 11
dim as Der1 d : d.a = 21 : d.j = 22
dim as Der2 e : e.i = 32 : e.j = 33
dim as any ptr ao = @o, ad = @d, ae = @e
'' integer ptr, any ptr, an unrelated UDT ptr, an integer, a double, its own pointer
#macro check( T, a, v, f )
    scope
        dim as integer ptr ip = a
        dim as Plain1 ptr np = a
        dim as const integer ptr cp = a
        dim as integer n = cast( integer, a )
        dim as double db = n
        print peek( T, ip ).f, peek( T, a ).f, peek( T, np ).f, peek( T, n ).f, peek( T, db ).f, peek( T, @v ).f, peek( T, cp ).f
        with peek( T, ip ) : print .f : .f += 1 : end with
        with peek( T, np ) : print .f : .f += 1 : end with
        with peek( T, n ) : print .f : .f += 1 : end with
        dim as T c = peek( T, ip )
        c.f += 100 : poke T, ip, c : print v.f
        c.f += 100 : poke T, np, c : print v.f
        c.f += 100 : poke T, a, c : print v.f
        c.f += 100 : poke T, n, c : print v.f
        c.f += 100 : poke T, db, c : print v.f
        peek( T, np ).f = 7 : print v.f
    end scope
#endmacro
check( Obj1, ao, o, i )
check( Der1, ad, d, j )
check( Der2, ae, e, j )
'' the other way: a derived pointer as the address of anything
dim as Der1 ptr pd = @d
print peek( integer, pd ), peek( Plain1, pd ).w, peek( typeof( d ), pd ).a, peek( Base1, pd ).a
print sizeof( peek( Der1 ptr, pd ) )
