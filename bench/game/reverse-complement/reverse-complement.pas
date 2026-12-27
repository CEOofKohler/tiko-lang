{ reverse-complement: write the reverse complement of each DNA sequence. }
program reverse_complement;

{$mode objfpc}

uses SysUtils;

const
  LineLen = 60;
  FromCodes: AnsiString = 'ACBDGHKMNSRUTWVYacbdghkmnsrutwvy';
  ToCodes: AnsiString = 'TGVHCDMKNSYAAWBRTGVHCDMKNSYAAWBR';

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

procedure Run;
var
  comp: array[Byte] of Byte;
  text, seq, dst: PByte;
  len, i, o, s, start: SizeInt;
  k, col: LongInt;
begin
  for k := 0 to 255 do
    comp[k] := k;
  for k := 1 to Length(FromCodes) do
    comp[Ord(FromCodes[k])] := Ord(ToCodes[k]);

  text := ReadAll(len);
  GetMem(seq, len + 1);
  GetMem(dst, len + len div LineLen + 2);
  o := 0;
  i := 0;
  while i < len do
  begin
    { header line, copied as is }
    start := i;
    while (i < len) and (text[i] <> 10) do
      Inc(i);
    Move(text[start], dst[o], i - start);
    o := o + i - start;
    dst[o] := 10;
    Inc(o);
    Inc(i);
    { sequence lines up to the next header, newlines dropped }
    s := 0;
    while (i < len) and (text[i] <> Ord('>')) do
    begin
      if text[i] <> 10 then
      begin
        seq[s] := text[i];
        Inc(s);
      end;
      Inc(i);
    end;
    { reversed and complemented, LineLen to a line }
    col := 0;
    while s > 0 do
    begin
      Dec(s);
      dst[o] := comp[seq[s]];
      Inc(o);
      Inc(col);
      if col = LineLen then
      begin
        dst[o] := 10;
        Inc(o);
        col := 0;
      end;
    end;
    if col > 0 then
    begin
      dst[o] := 10;
      Inc(o);
    end;
  end;
  FileWrite(StdOutputHandle, dst^, o);
  FreeMem(text);
  FreeMem(seq);
  FreeMem(dst);
end;

begin
  Run;
end.
