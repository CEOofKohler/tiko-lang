type P : as zstring ptr z : end type
dim as string s = "abc" : dim as string * 5 f = "abc" : dim as zstring * 5 z = "abc" : dim as wstring * 5 w = "abc"
dim as zstring ptr zp = @"abc" : dim as wstring ptr wp = @w : dim as long n = 1 : dim as P p1 : p1.z = zp
select case s : case zp : print 1 : end select
select case s : case @s : print 1 : end select
select case s : case zp to zp : print 1 : end select
select case s : case is = zp : print 1 : end select
select case s : case "a", zp : print 1 : end select
select case s : case *zp : print 1 : case else : print 2 : end select
select case f : case zp : print 1 : end select
select case z : case zp : print 1 : end select
select case w : case wp : print 1 : end select
select case "abc" : case zp : print 1 : end select
select case zp : case "a" : print 1 : end select
select case zp : case s : print 1 : end select
select case zp : case zp : print 1 : end select
select case zp : case z : print 1 : end select
select case zp : case *zp : print 1 : end select
select case zp : case 0 : print 1 : case else : print 2 : end select
select case *zp : case zp : print 1 : end select
select case *zp : case "abc" : print 1 : end select
select case n : case zp : print 1 : case else : print 2 : end select
select case p1.z : case "abc" : print 1 : case else : print 2 : end select
select case s : case p1.z : print 1 : end select
select case s : case 0 : print 1 : end select

