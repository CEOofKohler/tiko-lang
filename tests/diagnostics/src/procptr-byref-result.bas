'' A byref result against a byval one in two procedure pointers: fbc's warnings 4 + 28, 3 + 28 for
'' an argument.
dim shared g as long
function GR( ) byref as long : return g : end function
function GV( ) as long : return g : end function
type FR as function( ) byref as long
type FV as function( ) as long
dim a1 as FV = @GR                  '' 4
dim a2 as FR = @GV                  '' 4
a1 = @GR                            '' 4
a2 = a1                             '' 4
sub tv( p as FV ) : end sub
sub tr( p as FR ) : end sub
tv( @GR )                           '' 3
tr( a1 )                            '' 3
function r1( ) as FV
    return @GR                      '' 4
end function
function r2( ) as FR
    function = @GV                  '' 4
end function
dim pp as FV ptr = @a2              '' 4
static st as FV = @GR               '' 4
a1 = procptr( GR )                  '' 4
a1 = @GV : a2 = @GR : tv( @GV ) : tr( @GR ) : tr( a2 )
var v = @GR : v = a2
dim q as any ptr = @GR : a1 = q
