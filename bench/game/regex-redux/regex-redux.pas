{ regex-redux: match and replace DNA patterns with PCRE2 (JIT). }
program regex_redux;

{$mode objfpc}

uses SysUtils, ctypes;

{ Free Pascal ships no PCRE2 unit: the functions used here, declared by hand. }
{$ifndef windows}{$linklib c}{$endif}
const
  LibPcre2 = {$ifdef windows}'libpcre2-8-0.dll'{$else}'pcre2-8'{$endif};
  PCRE2_JIT_COMPLETE = 1;

type
  TOffsets = array[0..1] of csize_t;
  POffsets = ^TOffsets;

function pcre2_compile(pattern: PAnsiChar; len: csize_t; options: cuint32; out err: cint;
  out off: csize_t; ctx: Pointer): Pointer; cdecl; external LibPcre2 name 'pcre2_compile_8';
function pcre2_jit_compile(re: Pointer; options: cuint32): cint; cdecl;
  external LibPcre2 name 'pcre2_jit_compile_8';
function pcre2_jit_match(re: Pointer; subject: PByte; len, start: csize_t; options: cuint32;
  md, ctx: Pointer): cint; cdecl; external LibPcre2 name 'pcre2_jit_match_8';
function pcre2_match_data_create_from_pattern(re, ctx: Pointer): Pointer; cdecl;
  external LibPcre2 name 'pcre2_match_data_create_from_pattern_8';
function pcre2_get_ovector_pointer(md: Pointer): POffsets; cdecl;
  external LibPcre2 name 'pcre2_get_ovector_pointer_8';
procedure pcre2_match_data_free(md: Pointer); cdecl; external LibPcre2 name 'pcre2_match_data_free_8';
procedure pcre2_code_free(re: Pointer); cdecl; external LibPcre2 name 'pcre2_code_free_8';

const
  Variants: array[0..8] of AnsiString = (
    'agggtaaa|tttaccct',
    '[cgt]gggtaaa|tttaccc[acg]',
    'a[act]ggtaaa|tttacc[agt]t',
    'ag[act]gtaaa|tttac[agt]ct',
    'agg[act]taaa|ttta[agt]cct',
    'aggg[acg]aaa|ttt[cgt]ccct',
    'agggt[cgt]aa|tt[acg]accct',
    'agggta[cgt]a|t[acg]taccct',
    'agggtaa[cgt]|[acg]ttaccct');

  Subst: array[0..4, 0..1] of AnsiString = (
    ('tHa[Nt]', '<4>'),
    ('aND|caN|Ha[DS]|WaS', '<3>'),
    ('a[NSt]|BY', '<2>'),
    ('<[^>]*>', '|'),
    ('\|[^|][^|]*\|', '-'));

function Compile(const pattern: AnsiString): Pointer;
var
  err: cint;
  off: csize_t;
begin
  Result := pcre2_compile(PAnsiChar(pattern), Length(pattern), 0, err, off, nil);
  pcre2_jit_compile(Result, PCRE2_JIT_COMPLETE);
end;

function CountMatches(const pattern: AnsiString; s: PByte; len: SizeInt): SizeInt;
var
  re, md: Pointer;
  ov: POffsets;
  off: csize_t;
begin
  re := Compile(pattern);
  md := pcre2_match_data_create_from_pattern(re, nil);
  ov := pcre2_get_ovector_pointer(md);
  Result := 0;
  off := 0;
  while pcre2_jit_match(re, s, len, off, 0, md, nil) > 0 do
  begin
    Inc(Result);
    off := ov^[1];
  end;
  pcre2_match_data_free(md);
  pcre2_code_free(re);
end;

{ Every match of pattern in src replaced by rep, into dst; returns dst's length. }
function ReplaceAll(const pattern: AnsiString; src: PByte; len: SizeInt;
  const rep: AnsiString; dst: PByte): SizeInt;
var
  re, md: Pointer;
  ov: POffsets;
  off: csize_t;
begin
  re := Compile(pattern);
  md := pcre2_match_data_create_from_pattern(re, nil);
  ov := pcre2_get_ovector_pointer(md);
  Result := 0;
  off := 0;
  while pcre2_jit_match(re, src, len, off, 0, md, nil) > 0 do
  begin
    Move(src[off], dst[Result], ov^[0] - off);
    Result := Result + ov^[0] - off;
    Move(PAnsiChar(rep)^, dst[Result], Length(rep));
    Result := Result + Length(rep);
    off := ov^[1];
  end;
  Move(src[off], dst[Result], len - off);
  Result := Result + len - off;
  pcre2_match_data_free(md);
  pcre2_code_free(re);
end;

function ReadAll(out len: SizeInt): PByte;
var
  cap: SizeInt;
  got: LongInt;
begin
  cap := 1 shl 20;
  len := 0;
  GetMem(Result, cap);
  while True do
  begin
    if len = cap then
    begin
      cap := cap * 2;
      ReallocMem(Result, cap);
    end;
    got := FileRead(StdInputHandle, Result[len], cap - len);
    if got <= 0 then
      Break;
    len := len + got;
  end;
end;

var
  seq, a, b, t: PByte;
  ilen, clen, len: SizeInt;
  i: LongInt;
begin
  SetTextLineEnding(Output, #10);
  seq := ReadAll(ilen);
  { room for the substitutions, which can lengthen the text }
  GetMem(a, ilen * 2 + 16);
  GetMem(b, ilen * 2 + 16);
  clen := ReplaceAll('>.*'#10'|'#10, seq, ilen, '', a);

  for i := 0 to High(Variants) do
    WriteLn(Variants[i], ' ', CountMatches(Variants[i], a, clen));

  len := clen;
  for i := 0 to High(Subst) do
  begin
    len := ReplaceAll(Subst[i, 0], a, len, Subst[i, 1], b);
    t := a;
    a := b;
    b := t;
  end;
  WriteLn;
  WriteLn(ilen);
  WriteLn(clen);
  WriteLn(len);
  FreeMem(seq);
  FreeMem(a);
  FreeMem(b);
end.
