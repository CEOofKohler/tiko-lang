'' fbc's 182 for a bound below the lower one, a FLOAT constant's too: these made the array dynamic.
const K = -5
dim a1( -5.0 ) as long
dim shared a2( K * 1.5 ) as long
static a3( 2 to 1.4 ) as long
type G
    f( K / 2 ) as byte
end type
redim a4( -5.0 ) as long        '' fine: the run time's
