{ n-body: integrate the orbits of the Jovian planets. }
program n_body;

{$mode objfpc}
{$minfpconstprec 64}

uses SysUtils;

const
  SolarMass = 4 * 3.141592653589793 * 3.141592653589793;
  DaysPerYear = 365.24;
  NBodies = 5;

type
  PBody = ^TBody;
  TBody = record
    x, y, z, vx, vy, vz, mass: Double;
  end;

var
  bodies: array[0..NBodies - 1] of TBody = (
    (x: 0; y: 0; z: 0; vx: 0; vy: 0; vz: 0; mass: SolarMass),
    (x: 4.84143144246472090e+00; y: -1.16032004402742839e+00; z: -1.03622044471123109e-01;
     vx: 1.66007664274403694e-03 * DaysPerYear; vy: 7.69901118419740425e-03 * DaysPerYear;
     vz: -6.90460016972063023e-05 * DaysPerYear; mass: 9.54791938424326609e-04 * SolarMass),
    (x: 8.34336671824457987e+00; y: 4.12479856412430479e+00; z: -4.03523417114321381e-01;
     vx: -2.76742510726862411e-03 * DaysPerYear; vy: 4.99852801234917238e-03 * DaysPerYear;
     vz: 2.30417297573763929e-05 * DaysPerYear; mass: 2.85885980666130812e-04 * SolarMass),
    (x: 1.28943695621391310e+01; y: -1.51111514016986312e+01; z: -2.23307578892655734e-01;
     vx: 2.96460137564761618e-03 * DaysPerYear; vy: 2.37847173959480950e-03 * DaysPerYear;
     vz: -2.96589568540237556e-05 * DaysPerYear; mass: 4.36624404335156298e-05 * SolarMass),
    (x: 1.53796971148509165e+01; y: -2.59193146099879641e+01; z: 1.79258772950371181e-01;
     vx: 2.68067772490389322e-03 * DaysPerYear; vy: 1.62824170038242295e-03 * DaysPerYear;
     vz: -9.51592254519715870e-05 * DaysPerYear; mass: 5.15138902046611451e-05 * SolarMass));

procedure Advance(dt: Double);
var
  i, j: LongInt;
  b, c: PBody;
  dx, dy, dz, d2, mag, bm, cm: Double;
begin
  for i := 0 to NBodies - 1 do
  begin
    b := @bodies[i];
    for j := i + 1 to NBodies - 1 do
    begin
      c := @bodies[j];
      dx := b^.x - c^.x;
      dy := b^.y - c^.y;
      dz := b^.z - c^.z;
      d2 := dx * dx + dy * dy + dz * dz;
      mag := dt / (d2 * Sqrt(d2));
      bm := b^.mass * mag;
      cm := c^.mass * mag;
      b^.vx := b^.vx - dx * cm;
      b^.vy := b^.vy - dy * cm;
      b^.vz := b^.vz - dz * cm;
      c^.vx := c^.vx + dx * bm;
      c^.vy := c^.vy + dy * bm;
      c^.vz := c^.vz + dz * bm;
    end;
  end;
  for i := 0 to NBodies - 1 do
  begin
    b := @bodies[i];
    b^.x := b^.x + dt * b^.vx;
    b^.y := b^.y + dt * b^.vy;
    b^.z := b^.z + dt * b^.vz;
  end;
end;

function Energy: Double;
var
  i, j: LongInt;
  b, c: PBody;
  dx, dy, dz: Double;
begin
  Result := 0.0;
  for i := 0 to NBodies - 1 do
  begin
    b := @bodies[i];
    Result := Result + 0.5 * b^.mass * (b^.vx * b^.vx + b^.vy * b^.vy + b^.vz * b^.vz);
    for j := i + 1 to NBodies - 1 do
    begin
      c := @bodies[j];
      dx := b^.x - c^.x;
      dy := b^.y - c^.y;
      dz := b^.z - c^.z;
      Result := Result - (b^.mass * c^.mass) / Sqrt(dx * dx + dy * dy + dz * dz);
    end;
  end;
end;

procedure OffsetMomentum;
var
  i: LongInt;
  px, py, pz: Double;
begin
  px := 0.0;
  py := 0.0;
  pz := 0.0;
  for i := 0 to NBodies - 1 do
  begin
    px := px + bodies[i].vx * bodies[i].mass;
    py := py + bodies[i].vy * bodies[i].mass;
    pz := pz + bodies[i].vz * bodies[i].mass;
  end;
  bodies[0].vx := -px / SolarMass;
  bodies[0].vy := -py / SolarMass;
  bodies[0].vz := -pz / SolarMass;
end;

var
  i, n: LongInt;
begin
  SetTextLineEnding(Output, #10);
  n := StrToIntDef(ParamStr(1), 1000);
  OffsetMomentum;
  WriteLn(Energy:0:9);
  for i := 1 to n do
    Advance(0.01);
  WriteLn(Energy:0:9);
end.
