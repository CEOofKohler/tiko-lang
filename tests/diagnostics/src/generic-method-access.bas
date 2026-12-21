type PV
    k as int32
  private:
    declare function S( of T )( byval a as T ) as string
    declare static function SS( of T )( byval a as T ) as string
  protected:
    declare function PR( of T )( byval a as T ) as string
end type
function PV.S( of T )( byval a as T ) as string
    return "s"
end function
function PV.SS( of T )( byval a as T ) as string
    return "ss"
end function
function PV.PR( of T )( byval a as T ) as string
    return "p" & this.S( a )
end function

type PD extends PV
    declare function Ok( ) as string
end type
function PD.Ok( ) as string
    return this.PR( 1 )
end function

dim as PV pv1
dim as PD pd1
print pv1.S( 1 )
print PV.SS( 2.5 )
print pv1.PR( 1ll ); pv1.PR( "x" )
print pd1.Ok( )
