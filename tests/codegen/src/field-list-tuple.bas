'' A tuple's element takes one value: a Q where a Q is wanted is copied whole, though it casts to its
'' first field's type, and is converted where a long is. tiko only: fbc 1.10.1 has no tuples.
type Q : v as long : w as long : declare operator cast( ) as long : end type
operator Q.cast( ) as long : return 1000 + v : end operator
type N : a as long : b as long : end type
dim as Q q1 = ( 2, 3 )
dim as N nn = ( 5, 6 )
dim as ( Q, long ) u = ( q1, 1 )
print u._1.v; u._1.w; u._2
dim as ( long, Q ) z = ( 4, q1 )
print z._1; z._2.v; z._2.w
dim as ( N, long ) y = ( nn, 1 )
print y._1.a; y._1.b; y._2
dim as ( long, long ) x = ( q1, 7 )
print x._1; x._2
