'' A T, or what derives from it, given to 'new T', 'T( )' or 'type<T>( )' when T has a constructor
'' and no copy constructor: fbc's 7 over one constructor, 99 over a set, on each line marked.
type Z : q as long : end type
type A : v as long : declare constructor( ) : end type
constructor A( ) : end constructor
type B extends A : k as long : end type
type C : v as long : declare constructor( ) : declare constructor( byval n as long ) : declare destructor( ) : end type
constructor C( ) : end constructor
constructor C( byval n as long ) : end constructor
destructor C( ) : end destructor
type L : v as long : declare constructor( ) : declare operator let( byref r as const L ) : end type
constructor L( ) : end constructor
operator L.let( byref r as const L ) : end operator
type E : v as long : declare constructor( ) : declare constructor( byref o as const E ) : end type
constructor E( ) : end constructor
constructor E( byref o as const E ) : end constructor
type G extends E : k as long : end type
type M : f as A : declare constructor( ) : end type
constructor M( ) : end constructor
dim oa as A, ob as B, oc as C, ol as L, oe as E, og as G, om as M, oz as Z
dim pa as A ptr = new A( oa )                    '' 7
pa = new A( ob )                                 '' 7
pa = new A( *pa )                                '' 7
print type<A>( oa ).v                            '' 7
print A( ob ).v                                  '' 7
dim pc as C ptr = new C( oc )                    '' 99
pc = new C( oz )                                 '' 99
print type<C>( oc ).v; C( oc ).v                 '' 99 twice
dim pl as L ptr = new L( ol )                    '' 7
dim pg as G ptr = new G( oe )                    '' 99
dim pe as E ptr = new E( og )
pg = new G( og )
dim pm as M ptr = new M( om )
dim qa as A = oa
'' Placement is a copy in tiko (fbc's 7, and 99), but for a T with a destructor to balance and no
'' default constructor.
type R : v as long : declare constructor( byval n as long ) : declare destructor( ) : end type
constructor R( byval n as long ) : end constructor
destructor R( ) : end destructor
dim ra as R = R( 1 ), rb as R = R( 2 )
pa = new( pa ) A( oa )
pc = new( pc ) C( oc )
dim pr as R ptr = new( @ra ) R( rb )
