{ mandelbrot: the Mandelbrot set as a 1-bit portable bitmap. }
program mandelbrot;

{$mode objfpc}
{$minfpconstprec 64}

uses SysUtils;

var
  n, rowBytes: LongInt;
  pixels: PByte;

function Render(w, h: LongInt; p: PByte): PByte;
var
  x, y, i, bits, acc: LongInt;
  cr, ci, zr, zi, tr, ti: Double;
begin
  for y := 0 to h - 1 do
  begin
    ci := 2.0 * y / h - 1.0;
    acc := 0;
    bits := 0;
    for x := 0 to w - 1 do
    begin
      cr := 2.0 * x / w - 1.5;
      zr := 0.0;
      zi := 0.0;
      tr := 0.0;
      ti := 0.0;
      i := 0;
      while (i < 50) and (tr + ti <= 4.0) do
      begin
        zi := (zr + zr) * zi + ci;
        zr := tr - ti + cr;
        tr := zr * zr;
        ti := zi * zi;
        Inc(i);
      end;
      acc := (acc shl 1) or Ord(tr + ti <= 4.0);
      Inc(bits);
      if bits = 8 then
      begin
        p^ := Byte(acc);
        Inc(p);
        acc := 0;
        bits := 0;
      end;
    end;
    if bits > 0 then
    begin
      p^ := Byte(acc shl (8 - bits));
      Inc(p);
    end;
  end;
  Result := p;
end;

var
  finish: PByte;
begin
  SetTextLineEnding(Output, #10);
  n := StrToIntDef(ParamStr(1), 200);
  rowBytes := (n + 7) div 8;
  GetMem(pixels, SizeInt(rowBytes) * n);
  finish := Render(n, n, pixels);
  WriteLn('P4');
  WriteLn(n, ' ', n);
  Flush(Output);
  FileWrite(StdOutputHandle, pixels^, finish - pixels);
  FreeMem(pixels);
end.
