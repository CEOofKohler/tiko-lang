dim shared d as double = 2.5
const np as any ptr = 0
dim a1( 1 ) as long = { 1, @d }
dim a2( 1, 1 ) as short = { { 1, @d }, { @d, 2 } }
dim shared a4( 1 ) as single = { @d, 0 }
dim a5( 0 ) as double = { @d }
dim a6( 0 ) as boolean = { @d }
type V : a as long : b as single : end type
dim v1 as V = ( 1, @d )
dim v2 as V = ( @d, 1 )
dim ok1( 0 ) as long = { np }
dim ok2( 0 ) as long = { cast( long, cast( integer, @d ) ) }
dim ok3( 0 ) as any ptr = { @d }
