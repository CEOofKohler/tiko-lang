'' H5 stage 5: a QUALIFIED call in a constant -- 'ns.Sq( 4 )' -- is a CTFE request like an
'' unqualified one. It was let be unjudged: never computed, so where Resolve read it -- the N of
'' 'zstring * K' -- it was 0, and the field one byte, silently (tests/mir/ctfe-qualified-run.test).
namespace ns
    function Sq( byval k as integer ) as integer
        return k * k
    end function
end namespace
const K = ns.Sq( 4 )
type T
    as zstring * K z
end type
type U
    as zstring * ns.Sq( 3 ) z
end type
print K; sizeof( T ); sizeof( U )
