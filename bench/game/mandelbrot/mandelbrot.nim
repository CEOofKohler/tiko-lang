# mandelbrot: the Mandelbrot set as a 1-bit portable bitmap.

import std/os, std/strutils

when defined(windows):
  proc c_setmode(fd, mode: cint): cint {.importc: "_setmode", header: "<io.h>".}
  discard c_setmode(1, 0x8000)  # stdout binary: _O_BINARY

let n = if paramCount() > 0: parseInt(paramStr(1)) else: 200
let w = n
let h = n
let rowBytes = (w + 7) div 8
var bitmap = newSeqUninit[uint8](rowBytes * h)
var p = 0
for y in 0 ..< h:
  let ci = 2.0 * float(y) / float(h) - 1.0
  var byt, bits = 0
  for x in 0 ..< w:
    let cr = 2.0 * float(x) / float(w) - 1.5
    var zr, zi, tr, ti = 0.0
    var i = 0
    while i < 50 and tr + ti <= 4.0:
      zi = (zr + zr) * zi + ci
      zr = tr - ti + cr
      tr = zr * zr
      ti = zi * zi
      inc i
    byt = (byt shl 1) or ord(tr + ti <= 4.0)
    inc bits
    if bits == 8:
      bitmap[p] = uint8(byt)
      inc p
      byt = 0
      bits = 0
  if bits > 0:
    bitmap[p] = uint8(byt shl (8 - bits))
    inc p
stdout.write "P4\n", w, " ", h, "\n"
discard stdout.writeBuffer(addr bitmap[0], p)
