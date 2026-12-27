{ fasta: generate DNA sequences by copying and by weighted random selection. }
program fasta;

{$mode objfpc}
{$inline on}
{$minfpconstprec 64}

uses SysUtils, Classes, BufStream;

const
  LineLen = 60;
  IM = 139968;
  IA = 3877;
  IC = 29573;

  Alu: AnsiString =
    'GGCCGGGCGCGGTGGCTCACGCCTGTAATCCCAGCACTTTGG' +
    'GAGGCCGAGGCGGGCGGATCACCTGAGGTCAGGAGTTCGAGA' +
    'CCAGCCTGGCCAACATGGTGAAACCCCGTCTCTACTAAAAAT' +
    'ACAAAAATTAGCCGGGCGTGGTGGCGCGCGCCTGTAATCCCA' +
    'GCTACTCGGGAGGCTGAGGCAGGAGAATCGCTTGAACCCGGG' +
    'AGGCGGAGGTTGCAGTGAGCCGAGATCGCGCCACTGCACTCC' +
    'AGCCTGGGCGACAGAGCGAGACTCCGTCTCAAAAA';

type
  TFreq = record
    c: AnsiChar;
    p: Double;
  end;

const
  Iub: array[0..14] of TFreq = (
    (c: 'a'; p: 0.27), (c: 'c'; p: 0.12), (c: 'g'; p: 0.12), (c: 't'; p: 0.27),
    (c: 'B'; p: 0.02), (c: 'D'; p: 0.02), (c: 'H'; p: 0.02), (c: 'K'; p: 0.02),
    (c: 'M'; p: 0.02), (c: 'N'; p: 0.02), (c: 'R'; p: 0.02), (c: 'S'; p: 0.02),
    (c: 'V'; p: 0.02), (c: 'W'; p: 0.02), (c: 'Y'; p: 0.02));

  HomoSapiens: array[0..3] of TFreq = (
    (c: 'a'; p: 0.3029549426680), (c: 'c'; p: 0.1979883004921),
    (c: 'g'; p: 0.1975473066391), (c: 't'; p: 0.3015094502008));

var
  seed: LongInt = 42;
  { not WriteLn: Free Pascal flushes standard output after every one on Windows }
  output: TWriteBufStream;

function Rnd: Double; inline;
begin
  seed := (seed * IA + IC) mod IM;
  Result := 1.0 * seed / IM;
end;

procedure WriteHeader(const s: AnsiString);
begin
  output.WriteBuffer(s[1], Length(s));
end;

procedure RepeatFasta(const s: AnsiString; n: LongInt);
var
  doubled: AnsiString;
  line: array[0..LineLen] of AnsiChar;
  pos, count: LongInt;
begin
  doubled := s + Copy(s, 1, LineLen);
  pos := 0;
  while n > 0 do
  begin
    if n < LineLen then
      count := n
    else
      count := LineLen;
    Move(doubled[pos + 1], line[0], count);
    line[count] := #10;
    output.WriteBuffer(line, count + 1);
    pos := pos + count;
    if pos > Length(s) then
      pos := pos - Length(s);
    n := n - count;
  end;
end;

procedure RandomFasta(const table: array of TFreq; n: LongInt);
var
  cum: array[0..15] of Double;
  p, r: Double;
  line: array[0..LineLen] of AnsiChar;
  i, j, last, count: LongInt;
begin
  p := 0.0;
  for i := 0 to High(table) do
  begin
    p := p + table[i].p;
    cum[i] := p;
  end;
  last := High(table);
  while n > 0 do
  begin
    if n < LineLen then
      count := n
    else
      count := LineLen;
    for i := 0 to count - 1 do
    begin
      r := Rnd;
      j := 0;
      while (j < last) and (r >= cum[j]) do
        Inc(j);
      line[i] := table[j].c;
    end;
    line[count] := #10;
    output.WriteBuffer(line, count + 1);
    n := n - count;
  end;
end;

var
  n: LongInt;
begin
  output := TWriteBufStream.Create(THandleStream.Create(StdOutputHandle), 1 shl 16);
  output.SourceOwner := True;
  n := StrToIntDef(ParamStr(1), 1000);
  WriteHeader('>ONE Homo sapiens alu'#10);
  RepeatFasta(Alu, n * 2);
  WriteHeader('>TWO IUB ambiguity codes'#10);
  RandomFasta(Iub, n * 3);
  WriteHeader('>THREE Homo sapiens frequency'#10);
  RandomFasta(HomoSapiens, n * 5);
  output.Free;
end.
