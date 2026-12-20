# reverse-complement: write the reverse complement of each DNA sequence.

when defined(windows):
  proc c_setmode(fd, mode: cint): cint {.importc: "_setmode", header: "<io.h>".}
  discard c_setmode(0, 0x8000)  # stdin binary: _O_BINARY
  discard c_setmode(1, 0x8000)  # stdout binary

const lineWidth = 60

var comp: array[256, char]
for i in 0 .. 255:
  comp[i] = char(i)
const
  fromLetters = "ACBDGHKMNSRUTWVYacbdghkmnsrutwvy"
  toLetters = "TGVHCDMKNSYAAWBRTGVHCDMKNSYAAWBR"
for i in 0 ..< fromLetters.len:
  comp[ord(fromLetters[i])] = toLetters[i]

let src = stdin.readAll()
let length = src.len
var dna = newStringUninit(length + 1)
var dst = newStringUninit(length + length div lineWidth + 2)
var o, i = 0
while i < length:
  # header line, copied as is
  let start = i
  while i < length and src[i] != '\n':
    inc i
  copyMem(addr dst[o], unsafeAddr src[start], i - start)
  o += i - start
  dst[o] = '\n'
  inc o
  inc i
  # sequence lines up to the next header, newlines dropped
  var s = 0
  while i < length and src[i] != '>':
    if src[i] != '\n':
      dna[s] = src[i]
      inc s
    inc i
  # reversed and complemented, lineWidth to a line
  var col = 0
  while s > 0:
    dec s
    dst[o] = comp[ord(dna[s])]
    inc o
    inc col
    if col == lineWidth:
      dst[o] = '\n'
      inc o
      col = 0
  if col > 0:
    dst[o] = '\n'
    inc o
discard stdout.writeBuffer(addr dst[0], o)
