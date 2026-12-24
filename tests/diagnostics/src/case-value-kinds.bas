#define UT( N, C, E ) type N : z as zstring * 8 : k as long : declare operator cast( ) as C : end type : operator N.cast( ) as C : return E : end operator
UT( TZ, zstring ptr, @z )
UT( TL, long, k )
UT( TS, string, z )
UT( TP, long ptr, @k )
type TN : z as long : end type
dim shared as TZ az : dim shared as TL al : dim shared as TS st : dim shared as TP ap : dim shared as TN an
dim shared as string s : dim shared as long l : dim shared as boolean b : dim shared as long ptr p
dim shared as zstring * 4 z = "abc" : dim shared as zstring ptr zp : zp = @z : dim shared as wstring * 4 w = "abc" : dim shared as wstring ptr wp : wp = @w
select case s : case az : case is < az : case "a" to az : end select
select case s : case al : end select
select case s : case an : end select
select case l : case az : end select
select case l : case st : end select
select case l : case an : case ap : end select
select case p : case az : case an : end select
select case zp[ 0 ] : case 97 : case 90 to 99 : case is > 90 : end select
select case *zp : case 97 : end select
select case wp[ 0 ] : case 97 : end select
select case as const zp[ 0 ] : case 97 : end select
select case l : case zp[ 0 ] : case al : end select
select case s : case st : end select
select case p : case ap : end select
