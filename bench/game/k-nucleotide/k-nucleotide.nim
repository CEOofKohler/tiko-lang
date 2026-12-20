# k-nucleotide: count every k-nucleotide of the third sequence, k = 1 2 3 4 6 12 18.
#
# Counted with std/tables' CountTable, keyed by the k-mer packed two bits to
# a letter, as C packs it.

import std/tables, std/algorithm, std/strformat, std/strutils

when defined(windows):
  proc c_setmode(fd, mode: cint): cint {.importc: "_setmode", header: "<io.h>".}
  discard c_setmode(0, 0x8000)  # stdin binary: _O_BINARY
  discard c_setmode(1, 0x8000)  # stdout binary

proc codeOf(c: char): uint64 {.inline.} =
  case c
  of 'A': 0
  of 'C': 1
  of 'G': 2
  else: 3

proc countAll(dna: string, n, k: int): CountTable[uint64] =
  result = initCountTable[uint64]()
  let mask = (1'u64 shl (2 * k)) - 1
  var key = 0'u64
  for i in 0 ..< k - 1:
    key = (key shl 2) or codeOf(dna[i])
  for i in k - 1 ..< n:
    key = ((key shl 2) or codeOf(dna[i])) and mask
    result.inc(key)

proc writeFrequencies(dna: string, n, k: int) =
  const letters = "ACGT"
  let counts = countAll(dna, n, k)
  var entries = newSeqOfCap[(uint64, int)](counts.len)
  for key, count in counts:
    entries.add((key, count))
  entries.sort(proc (x, y: (uint64, int)): int =
    if x[1] != y[1]: cmp(y[1], x[1]) else: cmp(x[0], y[0]))
  let total = n - k + 1
  for (key, count) in entries:
    var name = newString(k)
    for j in 0 ..< k:
      name[j] = letters[int((key shr (2 * (k - 1 - j))) and 3)]
    stdout.write &"{name} {100.0 * float(count) / float(total):.3f}\n"
  stdout.write "\n"

proc writeCount(dna: string, n: int, frag: string) =
  let k = frag.len
  let counts = countAll(dna, n, k)
  var key = 0'u64
  for c in frag:
    key = (key shl 2) or codeOf(c)
  stdout.write counts[key], "\t", frag, "\n"

var text = stdin.readAll()
# the sequence after the ">THREE" header line, upper-cased, newlines dropped
var i = text.find("\n", text.find(">THREE")) + 1
var n = 0
while i < text.len:
  if text[i] != '\n':
    text[n] = char(ord(text[i]) and not 0x20)
    inc n
  inc i

writeFrequencies(text, n, 1)
writeFrequencies(text, n, 2)
writeCount(text, n, "GGT")
writeCount(text, n, "GGTA")
writeCount(text, n, "GGTATT")
writeCount(text, n, "GGTATTTTAATT")
writeCount(text, n, "GGTATTTTAATTTATAGT")
