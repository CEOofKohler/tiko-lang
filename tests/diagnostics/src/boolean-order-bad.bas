dim as boolean b, b2
dim as long i
dim as zstring * 4 zz
dim as zstring ptr z = @zz
print b < b2                                       '' bad
print b >= 1                                       '' bad
print i > b                                        '' bad
if b <= true then print 1                          '' bad
select case b
case false to true                                 '' bad
case is < true                                     '' bad
case i to 1                                        '' bad
case is = b2, is <> b2, true
end select
select case i
case b to 5                                        '' bad
case is >= b                                       '' bad
case is = b, 1 to 5, is > 9
end select
select case *z
case b                                             '' bad
end select
if (b = b2) andalso (b <> true) then print 1
