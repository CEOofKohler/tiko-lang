# fasta: generate DNA sequences by copying and by weighted random selection.

import std/os, std/strutils

proc c_setvbuf(f: File, buf: pointer, mode: cint, size: csize_t): cint {.
  importc: "setvbuf", header: "<stdio.h>".}
var IOFBF {.importc: "_IOFBF", header: "<stdio.h>".}: cint

when defined(windows):
  proc c_setmode(fd, mode: cint): cint {.importc: "_setmode", header: "<io.h>".}
  discard c_setmode(1, 0x8000)  # stdout binary: _O_BINARY

const
  lineWidth = 60
  im = 139968
  ia = 3877
  ic = 29573
  alu = "GGCCGGGCGCGGTGGCTCACGCCTGTAATCCCAGCACTTTGG" &
        "GAGGCCGAGGCGGGCGGATCACCTGAGGTCAGGAGTTCGAGA" &
        "CCAGCCTGGCCAACATGGTGAAACCCCGTCTCTACTAAAAAT" &
        "ACAAAAATTAGCCGGGCGTGGTGGCGCGCGCCTGTAATCCCA" &
        "GCTACTCGGGAGGCTGAGGCAGGAGAATCGCTTGAACCCGGG" &
        "AGGCGGAGGTTGCAGTGAGCCGAGATCGCGCCACTGCACTCC" &
        "AGCCTGGGCGACAGAGCGAGACTCCGTCTCAAAAA"

type Freq = tuple[c: char, p: float]

const iub: array[15, Freq] = [
  ('a', 0.27), ('c', 0.12), ('g', 0.12), ('t', 0.27),
  ('B', 0.02), ('D', 0.02), ('H', 0.02), ('K', 0.02),
  ('M', 0.02), ('N', 0.02), ('R', 0.02), ('S', 0.02),
  ('V', 0.02), ('W', 0.02), ('Y', 0.02)]

const homosapiens: array[4, Freq] = [
  ('a', 0.3029549426680), ('c', 0.1979883004921),
  ('g', 0.1975473066391), ('t', 0.3015094502008)]

var seed = 42

proc rnd(): float {.inline.} =
  seed = (seed * ia + ic) mod im
  1.0 * float(seed) / float(im)

proc repeatFasta(s: string, n: int) =
  let doubled = s & s[0 ..< lineWidth]
  var line: array[lineWidth + 1, char]
  var pos = 0
  var n = n
  while n > 0:
    let count = min(n, lineWidth)
    copyMem(addr line[0], unsafeAddr doubled[pos], count)
    line[count] = '\n'
    discard stdout.writeBuffer(addr line[0], count + 1)
    pos += count
    if pos > s.len:
      pos -= s.len
    n -= count

proc randomFasta(table: openArray[Freq], n: int) =
  var cum: array[16, float]
  var p = 0.0
  for i, f in table:
    p += f.p
    cum[i] = p
  let last = table.len - 1
  var line: array[lineWidth + 1, char]
  var n = n
  while n > 0:
    let count = min(n, lineWidth)
    for i in 0 ..< count:
      let r = rnd()
      var j = 0
      while j < last and r >= cum[j]:
        inc j
      line[i] = table[j].c
    line[count] = '\n'
    discard stdout.writeBuffer(addr line[0], count + 1)
    n -= count

var outBuf: array[1 shl 16, char]
discard c_setvbuf(stdout, addr outBuf[0], IOFBF, csize_t(outBuf.len))

let n = if paramCount() > 0: parseInt(paramStr(1)) else: 1000
stdout.write ">ONE Homo sapiens alu\n"
repeatFasta(alu, n * 2)
stdout.write ">TWO IUB ambiguity codes\n"
randomFasta(iub, n * 3)
stdout.write ">THREE Homo sapiens frequency\n"
randomFasta(homosapiens, n * 5)
