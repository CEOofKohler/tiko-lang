{ pidigits: the digits of pi, by the unbounded spigot algorithm on GMP integers. }
program pidigits;

{$mode objfpc}

uses SysUtils, ctypes;

{ Free Pascal ships a gmp unit for Unix only: the functions used here, declared by hand. }
{$ifndef windows}{$linklib c}{$endif}
const
  LibGmp = {$ifdef windows}'libgmp-10.dll'{$else}'gmp'{$endif};

type
  mpz_t = record
    alloc, size: cint;
    d: Pointer;
  end;

procedure mpz_init(var x: mpz_t); cdecl; external LibGmp name '__gmpz_init';
procedure mpz_init_set_ui(var x: mpz_t; v: culong); cdecl; external LibGmp name '__gmpz_init_set_ui';
procedure mpz_mul_ui(var r: mpz_t; constref a: mpz_t; b: culong); cdecl; external LibGmp name '__gmpz_mul_ui';
procedure mpz_addmul_ui(var r: mpz_t; constref a: mpz_t; b: culong); cdecl; external LibGmp name '__gmpz_addmul_ui';
procedure mpz_submul_ui(var r: mpz_t; constref a: mpz_t; b: culong); cdecl; external LibGmp name '__gmpz_submul_ui';
procedure mpz_add(var r: mpz_t; constref a, b: mpz_t); cdecl; external LibGmp name '__gmpz_add';
procedure mpz_tdiv_q(var q: mpz_t; constref n, d: mpz_t); cdecl; external LibGmp name '__gmpz_tdiv_q';
function mpz_cmp(constref a, b: mpz_t): cint; cdecl; external LibGmp name '__gmpz_cmp';
function mpz_get_ui(constref a: mpz_t): culong; cdecl; external LibGmp name '__gmpz_get_ui';

var
  tmp1, tmp2, acc, den, num: mpz_t;

function ExtractDigit(nth: culong): culong;
begin
  mpz_mul_ui(tmp1, num, nth);
  mpz_add(tmp2, tmp1, acc);
  mpz_tdiv_q(tmp1, tmp2, den);
  Result := mpz_get_ui(tmp1);
end;

procedure EliminateDigit(d: culong);
begin
  mpz_submul_ui(acc, den, d);
  mpz_mul_ui(acc, acc, 10);
  mpz_mul_ui(num, num, 10);
end;

procedure NextTerm(k: culong);
var
  k2: culong;
begin
  k2 := k * 2 + 1;
  mpz_addmul_ui(acc, num, 2);
  mpz_mul_ui(acc, acc, k2);
  mpz_mul_ui(den, den, k2);
  mpz_mul_ui(num, num, k);
end;

var
  n, i: LongInt;
  k, d: culong;
  digits: AnsiString;
begin
  SetTextLineEnding(Output, #10);
  n := StrToIntDef(ParamStr(1), 30);
  mpz_init(tmp1);
  mpz_init(tmp2);
  mpz_init_set_ui(acc, 0);
  mpz_init_set_ui(den, 1);
  mpz_init_set_ui(num, 1);
  digits := '';
  k := 0;
  i := 0;
  while i < n do
  begin
    Inc(k);
    NextTerm(k);
    if mpz_cmp(num, acc) > 0 then
      Continue;
    d := ExtractDigit(3);
    if d <> ExtractDigit(4) then
      Continue;
    digits := digits + Chr(Ord('0') + d);
    Inc(i);
    if (Length(digits) = 10) or (i = n) then
    begin
      WriteLn(digits, '':10 - Length(digits), #9':', i);
      digits := '';
    end;
    EliminateDigit(d);
  end;
end.
