'' 'type<T>( )' and 'type( )' as a generic type's field initialiser, T with nothing to construct.
type T0 : x as long : end type
type Box( of T )
    v as T = type<T>( )
    w as T = type( )
end type
dim b as Box( of T0 )
