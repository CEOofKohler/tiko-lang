type F : a( 0 to 1 ) as long : end type
dim shared as long arr( 0 to 3 ) : dim shared as string sa( 0 to 1 ) : dim shared as F f1
for i as long = arr( ) to 1 : next
for i as long = 0 to arr( ) : next
for i as long = 0 to 1 step arr( ) : next
print len( arr( ) )
print sizeof( arr( ) )
print len( sa( ) )
print len( arr ), sizeof( arr ), len( f1.a( ) ), len( arr( 1 ) )
for i as long = arr( 0 ) to arr( 1 ) step arr( 2 ) + 1 : exit for : next
