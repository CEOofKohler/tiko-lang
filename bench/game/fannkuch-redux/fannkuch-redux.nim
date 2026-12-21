# fannkuch-redux: the most pancake flips over all permutations of 0..n-1.

import std/os, std/strutils

when defined(windows):
  proc c_setmode(fd, mode: cint): cint {.importc: "_setmode", header: "<io.h>".}
  discard c_setmode(1, 0x8000)  # stdout binary: _O_BINARY

proc fannkuch(n: int, checksum: var int): int =
  var perm, perm1, count: array[16, int]
  var maxFlips, permCount = 0
  var r = n
  checksum = 0
  for i in 0 ..< n:
    perm1[i] = i
  while true:
    while r != 1:
      count[r - 1] = r
      dec r
    for i in 0 ..< n:
      perm[i] = perm1[i]
    var flips = 0
    var k = perm[0]
    while k != 0:
      let k2 = (k + 1) shr 1
      for i in 0 ..< k2:
        swap(perm[i], perm[k - i])
      inc flips
      k = perm[0]
    if flips > maxFlips:
      maxFlips = flips
    checksum += (if permCount mod 2 == 0: flips else: -flips)
    while true:
      if r == n:
        return maxFlips
      let perm0 = perm1[0]
      for i in 0 ..< r:
        perm1[i] = perm1[i + 1]
      perm1[r] = perm0
      dec count[r]
      if count[r] > 0:
        break
      inc r
    inc permCount

let n = if paramCount() > 0: parseInt(paramStr(1)) else: 7
var checksum: int
let maxFlips = fannkuch(n, checksum)
stdout.write checksum, "\nPfannkuchen(", n, ") = ", maxFlips, "\n"
