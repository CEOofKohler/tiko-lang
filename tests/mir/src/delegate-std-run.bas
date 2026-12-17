'' std/containers' MapArray, FilterArray and ReduceArray, and std/events, over delegates.
#import "std/containers"
#import "std/events"
type Person
    as string name
    as long age
end type
type Log_
    as long n
    declare sub OnSaved( byref p as ustring )
end type
sub Log_.OnSaved( byref p as ustring ) : n += 1 : print "log "; p; n : end sub

dim as containers.Array( of long ) xs = { 1, 2, 3, 4 }
var sq = containers.MapArray( xs, function( byref x as long ) as long : return x * x : end function )
for i as long = 0 to sq.Count( ) - 1 : print sq[ i ]; : next : print
var even = containers.FilterArray( xs, function( byref x as long ) as boolean : return ( x and 1 ) = 0 : end function )
print even.Count( ), even[ 0 ], even[ 1 ]
print containers.ReduceArray( xs, 0.5, function( byval acc as double, byref x as long ) as double : return acc + x : end function )
dim as containers.Array( of Person ) people
dim as Person p
p.name = "ann" : p.age = 30 : people.Push( p )
p.name = "bob" : p.age = 12 : people.Push( p )
var names = containers.MapArray( people, function( byref q as Person ) as string : return q.name : end function )
dim as long minAge = 18
var adults = containers.FilterArray( people, function[ byval minAge ]( byref q as Person ) as boolean : return q.age >= minAge : end function )
print names[ 0 ], names[ 1 ], adults.Count( ), adults[ 0 ].name

dim as Log_ auditLog
dim as events.Event( of ustring ) saved
dim as int32 token = saved.Add( sub( byref s as ustring ) : print "saved "; s : end sub )
saved.Add( @auditLog.OnSaved )
saved.Raise( "report.pdf" )
print saved.Remove( token ), saved.Remove( token ), saved.Count( )
saved.Raise( "b.pdf" )
dim as events.Event tick
dim as long ticks = 0
tick.Add( sub[ byref ticks ]( ) : ticks += 1 : end sub )
tick.Raise( ) : tick.Raise( )
print "ticks"; ticks
dim as events.Event( of string, long ) kv
kv.Add( sub( byref k as string, byref v as long ) : print k; "="; v : end sub )
kv.Raise( "x", 5 )
