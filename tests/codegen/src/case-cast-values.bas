'' A CASE value read through its type's cast, and a ustring value beside another kind of text.
type L : z as long : declare operator cast( ) as long : end type
operator L.cast( ) as long : return z : end operator
type D : z as double : declare operator cast( ) as double : end type
operator D.cast( ) as double : return z : end operator
type W : z as wstring * 8 : declare operator cast( ) byref as wstring : end type
operator W.cast( ) byref as wstring : return z : end operator
type Z : z as zstring * 8 : declare operator cast( ) byref as zstring : end type
operator Z.cast( ) byref as zstring : return z : end operator
type P : z as long ptr : declare operator cast( ) as long ptr : end type
operator P.cast( ) as long ptr : return z : end operator
dim as L l1 : l1.z = 97 : dim as D d1 : d1.z = 2.5 : dim as W w1 : w1.z = "abc" : dim as Z z1 : z1.z = "abc" : dim as P p1
dim as long n = 97, m = 97 : dim as string s = "abc" : dim as zstring * 8 fz = "abc" : dim as wstring * 8 fw = "abc" : p1.z = @n
dim as boolean b = true
select case n : case 5 : print "no" : case l1 : print "long" : end select
select case n : case is < l1 : print "no" : case 90 to l1 : print "range" : end select
select case 2.5 : case d1 : print "double" : end select
select case n : case z1 : print "character" : end select
select case s : case w1 : print "wide cast" : end select
select case fz : case w1 : print "wide cast, zstring" : end select
select case s : case z1 : print "zstring cast" : end select
select case @n : case @m : print "no" : case p1 : print "pointer" : end select
select case b : case 97.0 : print "no" : case -1.0 : print "minus one" : end select
