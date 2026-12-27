{ spectral-norm: the spectral norm of an infinite matrix, by the power method. }
program spectral_norm;

{$mode objfpc}
{$inline on}
{$minfpconstprec 64}

uses SysUtils;

type
  TVector = array of Double;

function A(i, j: LongInt): Double; inline;
begin
  Result := 1.0 / ((i + j) * (i + j + 1) div 2 + i + 1);
end;

procedure MultAv(n: LongInt; const v, av: TVector);
var
  i, j: LongInt;
  sum: Double;
begin
  for i := 0 to n - 1 do
  begin
    sum := 0.0;
    for j := 0 to n - 1 do
      sum := sum + A(i, j) * v[j];
    av[i] := sum;
  end;
end;

procedure MultAtv(n: LongInt; const v, atv: TVector);
var
  i, j: LongInt;
  sum: Double;
begin
  for i := 0 to n - 1 do
  begin
    sum := 0.0;
    for j := 0 to n - 1 do
      sum := sum + A(j, i) * v[j];
    atv[i] := sum;
  end;
end;

procedure MultAtAv(n: LongInt; const v, atav, tmp: TVector);
begin
  MultAv(n, v, tmp);
  MultAtv(n, tmp, atav);
end;

var
  n, i: LongInt;
  u, v, tmp: TVector;
  vbv, vv: Double;
begin
  SetTextLineEnding(Output, #10);
  n := StrToIntDef(ParamStr(1), 100);
  SetLength(u, n);
  SetLength(v, n);
  SetLength(tmp, n);
  for i := 0 to n - 1 do
    u[i] := 1.0;
  for i := 1 to 10 do
  begin
    MultAtAv(n, u, v, tmp);
    MultAtAv(n, v, u, tmp);
  end;
  vbv := 0.0;
  vv := 0.0;
  for i := 0 to n - 1 do
  begin
    vbv := vbv + u[i] * v[i];
    vv := vv + v[i] * v[i];
  end;
  WriteLn(Sqrt(vbv / vv):0:9);
end.
