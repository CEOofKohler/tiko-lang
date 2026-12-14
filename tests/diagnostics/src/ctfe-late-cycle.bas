'' H5 STAGE 4: A VALUE THAT DEPENDS ON ITSELF. K sizes T, and F reads the size of T: each pass
'' computes K one larger than the size the last pass gave T, so no pass agrees with the one before
'' (ctfe/ctfecarry.tiko) and K is refused. fbc refuses K as error 11.
declare function F( ) as integer
const K = F( )
type T
    as zstring * 4 a
    as zstring * K b
end type
function F( ) as integer
    return sizeof( T ) + 1
end function
print K
