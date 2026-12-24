'' See ../swap-ptr-int-run.test.
type U
	f as integer
	q as any ptr
end type
dim as any ptr p = 0
dim as integer i = 9
dim as ulongint x = 4
dim as U z
swap p, i : print cast( integer, p ); i
swap x, p : print cast( integer, p ); x
z.f = 5 : swap z.f, z.q : print z.f; cast( integer, z.q )
dim as sub( ) sp = 0
i = 7 : swap sp, i : print cast( integer, sp ); i
dim shared as zstring ptr gz
dim shared as longint gl = 3
swap gz, gl : print cast( integer, gz ); gl
