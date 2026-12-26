type U8 as ustring * 8
type Z8 as zstring * 8
type W8 as wstring * 8
type FT as function( ) byref as string
type Rec
    as string s
    as zstring * 6 z( 3 )
    declare operator [ ]( byval i as long ) byref as string
end type
dim shared as long n
dim shared as string s, arr( 3 )
dim shared as ustring u
dim shared as U8 v8
dim shared as Z8 z
dim shared as W8 w, wa( 3 )
dim shared as Rec r
function i( ) as long : n += 1 : return n : end function
function fstr( ) byref as string : n += 1 : return s : end function
function fp( ) as string ptr : n += 1 : return @s : end function
function fu( ) byref as ustring : n += 1 : return u : end function
function f8( ) byref as U8 : n += 1 : return v8 : end function
function fz( ) byref as Z8 : n += 1 : return z : end function
function fw( ) byref as W8 : n += 1 : return w : end function
function old( ) byref as string : s = "old" : return s : end function
operator Rec.[ ]( byval k as long ) byref as string : n += 1 : return this.s : end operator

'' each text has the n from before the target's call
fstr( ) = "a" & n : print s
fstr( ) = str( n ) : print s
*fp( ) = "a" & n : print s
fu( ) = "a" & n : print u
f8( ) = "a" & n : print v8
fz( ) = "a" & n : print z
fw( ) = "a" & n : print w[ 1 ] - 48
r[ 0 ] = "a" & n : print r.s
dim as FT pf = @fstr
pf( ) = "a" & n : print s
n = 0
arr( i( ) ) = str( n ) : print arr( 1 )
r.z( i( ) ) = "z" & n : print r.z( 2 )
wa( i( ) ) = "a" & n : print wa( 3 )[ 1 ] - 48
'' a plain text is read after it
s = "was"
dim shared as string tx : tx = "new"
function ft_( ) byref as string : tx = "changed" : return s : end function
ft_( ) = tx : print s
tx = "new" : ft_( ) = tx & "!" : print s
s = "was" : old( ) = s & "!" : print s
'' and a compound one appends what the target's call left
n = 0 : s = "" : fstr( ) &= n : print s
