# spectral-norm: the spectral norm of an infinite matrix, by the power method.

import std/os, std/strutils, std/strformat, std/math

when defined(windows):
  proc c_setmode(fd, mode: cint): cint {.importc: "_setmode", header: "<io.h>".}
  discard c_setmode(1, 0x8000)  # stdout binary: _O_BINARY

proc a(i, j: int32): float =
  1.0 / float((i + j) * (i + j + 1) div 2 + i + 1)

proc multAv(v: seq[float], av: var seq[float]) =
  for i in 0 ..< v.len:
    var sum = 0.0
    for j in 0 ..< v.len:
      sum += a(int32(i), int32(j)) * v[j]
    av[i] = sum

proc multAtv(v: seq[float], atv: var seq[float]) =
  for i in 0 ..< v.len:
    var sum = 0.0
    for j in 0 ..< v.len:
      sum += a(int32(j), int32(i)) * v[j]
    atv[i] = sum

proc multAtAv(v: seq[float], atav, tmp: var seq[float]) =
  multAv(v, tmp)
  multAtv(tmp, atav)

let n = if paramCount() > 0: parseInt(paramStr(1)) else: 100
var u = newSeq[float](n)
var v = newSeq[float](n)
var tmp = newSeq[float](n)
for i in 0 ..< n:
  u[i] = 1.0
for i in 1 .. 10:
  multAtAv(u, v, tmp)
  multAtAv(v, u, tmp)
var vBv, vv = 0.0
for i in 0 ..< n:
  vBv += u[i] * v[i]
  vv += v[i] * v[i]
stdout.write &"{sqrt(vBv / vv):.9f}\n"
