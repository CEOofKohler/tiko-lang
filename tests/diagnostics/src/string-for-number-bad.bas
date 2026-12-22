type T
    as long x = "a"                                '' bad
    as boolean q( 1 ) = { "a" }                    '' bad
end type
dim shared as long sl( 1 ) = { "a" }               '' bad
sub d1( byval x as boolean = "a" ) : end sub       '' bad
sub d2( byref x as const long = "a" ) : end sub    '' bad
sub d3( byval x as string = 1 ) : end sub          '' bad
dim as sub( byval x as long = "a" ) fp             '' bad
dim as boolean b
dim as long i
dim as string s
dim as zstring * 4 zz
dim as zstring ptr z = @zz
dim as boolean l1( 1 ) = { true, "a" }             '' bad
dim as long l2( 1 ) = { s }                        '' bad
dim as string l3( 1 ) = { "a", 1 }                 '' bad
static as boolean l4( 1 ) = { "a" }                '' bad
if b = "a" then print 1                            '' bad
if s <> b then print 1                             '' bad
if i = "a" then print 1                            '' bad
print 1.5 < s                                      '' bad
i = (z = "a")                                      '' bad
while i = zz : wend                                '' bad
if b = false andalso i = *z then print 1
if *z = "a" andalso i = z[0] then print 1
dim as string l5( 1 ) = { "a", *z }
