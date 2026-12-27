{ k-nucleotide: count every k-nucleotide of the third sequence, k = 1 2 3 4 6 12 18. }
program k_nucleotide;

{$mode delphi}
{$inline on}
{$minfpconstprec 64}

uses SysUtils, Generics.Defaults, Generics.Collections;

type
  TCounts = TDictionary<QWord, LongWord>;
  TEntry = TPair<QWord, LongWord>;

function CodeOf(c: Byte): QWord; inline;
begin
  case c of
    Ord('A'): Result := 0;
    Ord('C'): Result := 1;
    Ord('G'): Result := 2;
  else
    Result := 3;
  end;
end;

function CountAll(seq: PByte; len: SizeInt; k: LongInt): TCounts;
var
  mask, key: QWord;
  i: SizeInt;
  count: PLongWord;
begin
  Result := TCounts.Create;
  mask := (QWord(1) shl (2 * k)) - 1;
  key := 0;
  for i := 0 to k - 2 do
    key := (key shl 2) or CodeOf(seq[i]);
  for i := k - 1 to len - 1 do
  begin
    key := ((key shl 2) or CodeOf(seq[i])) and mask;
    if Result.TryGetMutableValue(key, count) then
      Inc(count^)
    else
      Result.Add(key, 1);
  end;
end;

function ByCountThenKey(const a, b: TEntry): Integer;
begin
  if a.Value <> b.Value then
    if a.Value < b.Value then
      Exit(1)
    else
      Exit(-1);
  if a.Key < b.Key then
    Exit(-1);
  Result := Ord(a.Key > b.Key);
end;

procedure WriteFrequencies(seq: PByte; len: SizeInt; k: LongInt);
const
  Letters: array[0..3] of AnsiChar = 'ACGT';
var
  counts: TCounts;
  entries: TArray<TEntry>;
  e: TEntry;
  name: AnsiString;
  j: LongInt;
begin
  counts := CountAll(seq, len, k);
  entries := counts.ToArray;
  TArrayHelper<TEntry>.Sort(entries, TComparer<TEntry>.Construct(ByCountThenKey));
  SetLength(name, k);
  for e in entries do
  begin
    for j := 0 to k - 1 do
      name[j + 1] := Letters[(e.Key shr (2 * (k - 1 - j))) and 3];
    WriteLn(name, ' ', 100.0 * e.Value / (len - k + 1):0:3);
  end;
  WriteLn;
  counts.Free;
end;

procedure WriteCount(seq: PByte; len: SizeInt; const frag: AnsiString);
var
  counts: TCounts;
  key: QWord;
  c: AnsiChar;
  count: LongWord;
begin
  counts := CountAll(seq, len, Length(frag));
  key := 0;
  for c in frag do
    key := (key shl 2) or CodeOf(Ord(c));
  if not counts.TryGetValue(key, count) then
    count := 0;
  WriteLn(count, #9, frag);
  counts.Free;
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

procedure Run;
const
  Header: array[0..5] of AnsiChar = '>THREE';
var
  text: PByte;
  len, i, n: SizeInt;
begin
  text := ReadAll(len);
  { the sequence after the ">THREE" header line, upper-cased, newlines dropped }
  i := 0;
  while (len - i < 6) or (CompareByte(text[i], Header, 6) <> 0) do
  begin
    while text[i] <> 10 do
      Inc(i);
    Inc(i);
  end;
  while text[i] <> 10 do
    Inc(i);
  Inc(i);
  n := 0;
  while i < len do
  begin
    if text[i] <> 10 then
    begin
      text[n] := text[i] and not $20;
      Inc(n);
    end;
    Inc(i);
  end;

  WriteFrequencies(text, n, 1);
  WriteFrequencies(text, n, 2);
  WriteCount(text, n, 'GGT');
  WriteCount(text, n, 'GGTA');
  WriteCount(text, n, 'GGTATT');
  WriteCount(text, n, 'GGTATTTTAATT');
  WriteCount(text, n, 'GGTATTTTAATTTATAGT');
  FreeMem(text);
end;

begin
  SetTextLineEnding(Output, #10);
  Run;
end.
