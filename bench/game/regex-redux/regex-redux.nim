# regex-redux: match and replace DNA patterns with PCRE2 (JIT).
#
# PCRE2 through a hand-written FFI: std/re and std/nre wrap the older PCRE,
# and C uses PCRE2. The unsuffixed pcre2_* names in pcre2.h are macros naming
# the *_8 functions, so those are the names imported here.

import std/strformat

when defined(windows):
  proc c_setmode(fd, mode: cint): cint {.importc: "_setmode", header: "<io.h>".}
  discard c_setmode(0, 0x8000)  # stdin binary: _O_BINARY
  discard c_setmode(1, 0x8000)  # stdout binary

type
  Code = distinct pointer
  MatchData = distinct pointer
  Bytes = ptr UncheckedArray[char]

const
  zeroTerminated = not csize_t(0)
  jitComplete = 1'u32

{.push cdecl.}
proc pcre2_compile(pattern: cstring, length: csize_t, options: uint32, err: ptr cint,
                   errOffset: ptr csize_t, ccontext: pointer): Code {.importc: "pcre2_compile_8".}
proc pcre2_jit_compile(code: Code, options: uint32): cint {.importc: "pcre2_jit_compile_8".}
proc pcre2_match_data_create_from_pattern(code: Code, gcontext: pointer): MatchData {.
  importc: "pcre2_match_data_create_from_pattern_8".}
proc pcre2_get_ovector_pointer(md: MatchData): ptr UncheckedArray[csize_t] {.
  importc: "pcre2_get_ovector_pointer_8".}
proc pcre2_jit_match(code: Code, subject: Bytes, length, startOffset: csize_t, options: uint32,
                     md: MatchData, mcontext: pointer): cint {.importc: "pcre2_jit_match_8".}
proc pcre2_match_data_free(md: MatchData) {.importc: "pcre2_match_data_free_8".}
proc pcre2_code_free(code: Code) {.importc: "pcre2_code_free_8".}
{.pop.}

proc compile(pattern: string): Code =
  var err: cint
  var off: csize_t
  result = pcre2_compile(cstring(pattern), zeroTerminated, 0, addr err, addr off, nil)
  discard pcre2_jit_compile(result, jitComplete)

proc countMatches(pattern: string, s: Bytes, length: int): int =
  let re = compile(pattern)
  let md = pcre2_match_data_create_from_pattern(re, nil)
  let ov = pcre2_get_ovector_pointer(md)
  var off: csize_t = 0
  while pcre2_jit_match(re, s, csize_t(length), off, 0, md, nil) > 0:
    inc result
    off = ov[1]
  pcre2_match_data_free(md)
  pcre2_code_free(re)

# Every match of pattern in src replaced by rep, into dst; returns dst's length.
proc replaceAll(pattern: string, src: Bytes, length: int, rep: string, dst: Bytes): int =
  let re = compile(pattern)
  let md = pcre2_match_data_create_from_pattern(re, nil)
  let ov = pcre2_get_ovector_pointer(md)
  var o, off = 0
  while pcre2_jit_match(re, src, csize_t(length), csize_t(off), 0, md, nil) > 0:
    let m = int(ov[0])
    copyMem(addr dst[o], addr src[off], m - off)
    o += m - off
    copyMem(addr dst[o], unsafeAddr rep[0], rep.len)
    o += rep.len
    off = int(ov[1])
  copyMem(addr dst[o], addr src[off], length - off)
  o += length - off
  pcre2_match_data_free(md)
  pcre2_code_free(re)
  o

const
  variants = [
    "agggtaaa|tttaccct",
    "[cgt]gggtaaa|tttaccc[acg]",
    "a[act]ggtaaa|tttacc[agt]t",
    "ag[act]gtaaa|tttac[agt]ct",
    "agg[act]taaa|ttta[agt]cct",
    "aggg[acg]aaa|ttt[cgt]ccct",
    "agggt[cgt]aa|tt[acg]accct",
    "agggta[cgt]a|t[acg]taccct",
    "agggtaa[cgt]|[acg]ttaccct"]
  subst = [
    ("tHa[Nt]", "<4>"),
    ("aND|caN|Ha[DS]|WaS", "<3>"),
    ("a[NSt]|BY", "<2>"),
    ("<[^>]*>", "|"),
    (r"\|[^|][^|]*\|", "-")]

var input = stdin.readAll()
let ilen = input.len
# room for the substitutions, which can lengthen the text
var bufA = newStringUninit(ilen * 2 + 16)
var bufB = newStringUninit(ilen * 2 + 16)
var a = cast[Bytes](addr bufA[0])
var b = cast[Bytes](addr bufB[0])
let clen = replaceAll(">.*\n|\n", cast[Bytes](addr input[0]), ilen, "", a)

for v in variants:
  stdout.write &"{v} {countMatches(v, a, clen)}\n"

var length = clen
for (pattern, rep) in subst:
  length = replaceAll(pattern, a, length, rep, b)
  swap(a, b)
stdout.write &"\n{ilen}\n{clen}\n{length}\n"
