type T : a as long : s as string : p as long ptr : end type
dim shared n as long, g as long
function f( ) as T
  dim r as T : r.p = @g
  n += 1 : if n > 3 then return r
  f.a = 3
  f.s &= "x"
  f.a += 1
  *f.p = 4
  f.p[ 0 ] = 5
  f( ).a = 6
  return r
end function
namespace NS
  function q( ) as T : NS.q.a = 1 : return type<T>( ) : end function
end namespace
type U : z as long : declare function m( ) as T : end type
function U.m( ) as T : m.a = 2 : dim r as T : return r : end function
print f( ).a
