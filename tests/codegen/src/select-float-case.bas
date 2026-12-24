'' CASE values with a fraction, over integers and a single: compared as the wider of the two types.
dim as long n = 2
select case n : case 2.5 : print "a equal" : case else : print "a not equal" : end select
select case n : case is < 2.5 : print "b below" : case else : print "b not below" : end select
select case n : case 2.1 to 2.4 : print "c inside" : case else : print "c outside" : end select
select case n : case 1.5 to 2.5 : print "d inside" : case else : print "d outside" : end select
select case n : case 2.0 : print "e equal" : case else : print "e not equal" : end select
dim as double d = 1.75
select case n : case 1, d, 3 : print "f listed" : case is > d : print "f above" : case else : print "f else" : end select
dim as single s = 2.5
select case n : case s : print "g equal" : case is <= s : print "g below" : case else : print "g else" : end select
dim as ulong u = 3000000000ul
select case u : case is > 2999999999.5 : print "h above" : case else : print "h not above" : end select
dim as ubyte b = 1
select case b : case 256.5 : print "i equal" : case 0.5 to 300.5 : print "i inside" : case else : print "i else" : end select
dim as single tenth = 0.1
select case tenth : case 0.1 : print "j equal" : case is > 0.1 : print "j above" : case else : print "j below" : end select
select case 2.5 : case 2 : print "k equal" : case s : print "k single" : case else : print "k else" : end select
