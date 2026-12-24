'' 'select case as const' over a span of 2^63 values or more. Each is over the 8192 limit.
dim shared as longint x

select case as const x
case 0 to 9223372036854775807
end select

select case as const x
case 0
case 1 to 9223372036854775807
end select

select case as const x
case -9223372036854775807 - 1 to -1
end select

select case as const x
case -9223372036854775807 - 1 to 9223372036854775807
end select

select case as const x
case -9223372036854775807 - 1
case 9223372036854775807
end select

'' -- accepted: 8192 values at the end of the type ------------------------------
select case as const x
case 9223372036854767616 to 9223372036854775807
end select
