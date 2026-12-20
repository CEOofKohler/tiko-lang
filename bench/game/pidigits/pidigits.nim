# pidigits: the digits of pi, by the unbounded spigot algorithm on GMP integers.
#
# GMP through a hand-written FFI (no package). mpz_* in gmp.h are macros
# naming the __gmpz_* functions, so those are the names imported here.

import std/os, std/strutils

when defined(windows):
  proc c_setmode(fd, mode: cint): cint {.importc: "_setmode", header: "<io.h>".}
  discard c_setmode(1, 0x8000)  # stdout binary: _O_BINARY

type
  Mpz {.bycopy.} = object
    alloc, size: cint
    d: pointer
  MpzPtr = ptr Mpz

{.push cdecl.}
proc gmpz_init(r: MpzPtr) {.importc: "__gmpz_init".}
proc gmpz_init_set_ui(r: MpzPtr, v: culong) {.importc: "__gmpz_init_set_ui".}
proc gmpz_mul_ui(r, a: MpzPtr, b: culong) {.importc: "__gmpz_mul_ui".}
proc gmpz_add(r, a, b: MpzPtr) {.importc: "__gmpz_add".}
proc gmpz_tdiv_q(q, n, d: MpzPtr) {.importc: "__gmpz_tdiv_q".}
proc gmpz_get_ui(a: MpzPtr): culong {.importc: "__gmpz_get_ui".}
proc gmpz_submul_ui(r, a: MpzPtr, b: culong) {.importc: "__gmpz_submul_ui".}
proc gmpz_addmul_ui(r, a: MpzPtr, b: culong) {.importc: "__gmpz_addmul_ui".}
proc gmpz_cmp(a, b: MpzPtr): cint {.importc: "__gmpz_cmp".}
{.pop.}

var tmp1, tmp2, acc, den, num: Mpz

proc extractDigit(nth: culong): culong =
  gmpz_mul_ui(addr tmp1, addr num, nth)
  gmpz_add(addr tmp2, addr tmp1, addr acc)
  gmpz_tdiv_q(addr tmp1, addr tmp2, addr den)
  gmpz_get_ui(addr tmp1)

proc eliminateDigit(d: culong) =
  gmpz_submul_ui(addr acc, addr den, d)
  gmpz_mul_ui(addr acc, addr acc, 10)
  gmpz_mul_ui(addr num, addr num, 10)

proc nextTerm(k: culong) =
  let k2 = k * 2 + 1
  gmpz_addmul_ui(addr acc, addr num, 2)
  gmpz_mul_ui(addr acc, addr acc, k2)
  gmpz_mul_ui(addr den, addr den, k2)
  gmpz_mul_ui(addr num, addr num, k)

let n = if paramCount() > 0: parseInt(paramStr(1)) else: 30
gmpz_init(addr tmp1)
gmpz_init(addr tmp2)
gmpz_init_set_ui(addr acc, 0)
gmpz_init_set_ui(addr den, 1)
gmpz_init_set_ui(addr num, 1)
var line = ""
var k: culong = 0
var i = 0
while i < n:
  inc k
  nextTerm(k)
  if gmpz_cmp(addr num, addr acc) > 0:
    continue
  let d = extractDigit(3)
  if d != extractDigit(4):
    continue
  line.add char(ord('0') + int(d))
  inc i
  if line.len == 10 or i == n:
    stdout.write alignLeft(line, 10), "\t:", i, "\n"
    line.setLen(0)
  eliminateDigit(d)
