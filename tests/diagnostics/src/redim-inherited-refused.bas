type TB
    dy( any ) as long
    fx( 0 to 1 ) as long
    sc as long
    tw( any, any ) as long
    declare sub me( )
end type
sub TB.me( )
end sub
type TD extends TB
    declare sub R( )
    declare static sub S( )
end type
dim dm( any ) as string
dim shared me( any ) as long
sub TD.R( )
    redim fx( 0 to 2 )
    redim fx( 0 to 2 ) as long
    redim sc( 0 to 2 )
    redim tw( 0 to 2 )
    redim dy( )
    redim dy( any )
    redim nothere( 0 to 2 )
    redim me( 0 to 2 )
end sub
sub TD.S( )
    redim dy( 0 to 2 )
end sub
type TM : dm( any ) as long : end type
type TN extends TM : declare sub R( ) : end type
sub TN.R( )
    redim dm( 0 to 2 )
end sub
