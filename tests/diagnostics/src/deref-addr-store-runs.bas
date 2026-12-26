type Rec
    as long ptr p
    as long ptr q( 2 )
end type
dim shared as long a = 1, b = 2, arr( 2 ) = { 10, 20, 30 }
dim shared as long ptr gp
function f( ) byref as long ptr : return gp : end function
sub setto( byref x as long ptr, byval to_ as long ptr ) : x = to_ : end sub
dim as long ptr p, q
dim as long ptr ptr pp = @p
dim as Rec t
dim as Rec ptr tp = @t
dim as long ptr ap( 2 )
@*p = @a : print *p
@( *p ) = @b : print *p
varptr( *p ) = @a : print *p
@**pp = @b : print *p
@*t.p = @a : print *t.p
@*tp->q( 1 ) = @b : print *t.q( 1 )
@*ap( 2 ) = @a : print *ap( 2 )
@*f( ) = @b : print *gp
@*p = @arr( 0 ) : @*p += 1 : print *p
@*p -= 1 : print *p
q = @a : swap @*p, q : print *p; *q
setto( @*p, @b ) : print *p
dim byref r1 as long ptr = @*p
r1 = @a : print *p
'' '*p' itself still writes through p
*p = 9 : print a
