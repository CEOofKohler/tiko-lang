{ fannkuch-redux: the most pancake flips over all permutations of 0..n-1. }
program fannkuch_redux;

{$mode objfpc}

uses SysUtils;

function Fannkuch(n: LongInt; out checksum: LongInt): LongInt;
var
  perm, perm1, count: array[0..15] of LongInt;
  maxFlips, permCount, r, i, flips, k, k2, t, perm0: LongInt;
begin
  maxFlips := 0;
  permCount := 0;
  r := n;
  checksum := 0;
  for i := 0 to n - 1 do
    perm1[i] := i;
  while True do
  begin
    while r <> 1 do
    begin
      count[r - 1] := r;
      Dec(r);
    end;
    for i := 0 to n - 1 do
      perm[i] := perm1[i];
    flips := 0;
    k := perm[0];
    while k <> 0 do
    begin
      k2 := (k + 1) shr 1;
      for i := 0 to k2 - 1 do
      begin
        t := perm[i];
        perm[i] := perm[k - i];
        perm[k - i] := t;
      end;
      Inc(flips);
      k := perm[0];
    end;
    if flips > maxFlips then
      maxFlips := flips;
    if permCount and 1 = 0 then
      checksum := checksum + flips
    else
      checksum := checksum - flips;
    while True do
    begin
      if r = n then
        Exit(maxFlips);
      perm0 := perm1[0];
      for i := 0 to r - 1 do
        perm1[i] := perm1[i + 1];
      perm1[r] := perm0;
      Dec(count[r]);
      if count[r] > 0 then
        Break;
      Inc(r);
    end;
    Inc(permCount);
  end;
end;

var
  n, checksum, maxFlips: LongInt;
begin
  SetTextLineEnding(Output, #10);
  n := StrToIntDef(ParamStr(1), 7);
  maxFlips := Fannkuch(n, checksum);
  WriteLn(checksum);
  WriteLn('Pfannkuchen(', n, ') = ', maxFlips);
end.
