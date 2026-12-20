'' '@', varptr, strptr, sadd, READ and INPUT over a bitfield: fbc 1.10.1's error 24 for the first
'' four and 58 for the others, measured 2026-12-20. Each was TKO0994, an internal compiler error.
type T
    b1 : 3 as long
    bb : 1 as boolean
    n as long
    declare sub m( )
end type
data 1, 2, 3, 4, 5

sub T.m( )
    print @b1                           '' no
    print @this.b1                      '' no
    print varptr( b1 )                  '' no
    read b1                             '' no
    read (this.b1)                      '' no
    input #1, b1                        '' no
    print @n                            '' ok
    read n                              '' ok
end sub

dim v as T
dim pv as T ptr = @v
dim k as long
print @v.b1                             '' no
print @(v.b1)                           '' no
print @pv->b1                           '' no
print varptr( v.b1 )                    '' no
print varptr( (v.b1) )                  '' no
print strptr( v.b1 )                    '' no
print sadd( v.b1 )                      '' no
read v.b1                               '' no
read k, v.bb                            '' no
input v.b1                              '' no
input "text"; v.b1                      '' no
input #1, k, v.b1                       '' no
print @v.n, varptr( v.n )               '' ok
read v.n                                '' ok
