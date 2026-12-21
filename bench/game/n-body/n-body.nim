# n-body: integrate the orbits of the Jovian planets.

import std/os, std/strutils, std/strformat, std/math

when defined(windows):
  proc c_setmode(fd, mode: cint): cint {.importc: "_setmode", header: "<io.h>".}
  discard c_setmode(1, 0x8000)  # stdout binary: _O_BINARY

const
  solarMass = 4 * PI * PI
  daysPerYear = 365.24

type Body = object
  x, y, z, vx, vy, vz, mass: float

var bodies = [
  Body(mass: solarMass),
  Body(x: 4.84143144246472090e+00, y: -1.16032004402742839e+00, z: -1.03622044471123109e-01,
       vx: 1.66007664274403694e-03 * daysPerYear, vy: 7.69901118419740425e-03 * daysPerYear,
       vz: -6.90460016972063023e-05 * daysPerYear, mass: 9.54791938424326609e-04 * solarMass),
  Body(x: 8.34336671824457987e+00, y: 4.12479856412430479e+00, z: -4.03523417114321381e-01,
       vx: -2.76742510726862411e-03 * daysPerYear, vy: 4.99852801234917238e-03 * daysPerYear,
       vz: 2.30417297573763929e-05 * daysPerYear, mass: 2.85885980666130812e-04 * solarMass),
  Body(x: 1.28943695621391310e+01, y: -1.51111514016986312e+01, z: -2.23307578892655734e-01,
       vx: 2.96460137564761618e-03 * daysPerYear, vy: 2.37847173959480950e-03 * daysPerYear,
       vz: -2.96589568540237556e-05 * daysPerYear, mass: 4.36624404335156298e-05 * solarMass),
  Body(x: 1.53796971148509165e+01, y: -2.59193146099879641e+01, z: 1.79258772950371181e-01,
       vx: 2.68067772490389322e-03 * daysPerYear, vy: 1.62824170038242295e-03 * daysPerYear,
       vz: -9.51592254519715870e-05 * daysPerYear, mass: 5.15138902046611451e-05 * solarMass),
]

proc advance(dt: float) =
  for i in 0 ..< bodies.len:
    for j in i + 1 ..< bodies.len:
      let dx = bodies[i].x - bodies[j].x
      let dy = bodies[i].y - bodies[j].y
      let dz = bodies[i].z - bodies[j].z
      let d2 = dx * dx + dy * dy + dz * dz
      let mag = dt / (d2 * sqrt(d2))
      let bm = bodies[i].mass * mag
      let cm = bodies[j].mass * mag
      bodies[i].vx -= dx * cm
      bodies[i].vy -= dy * cm
      bodies[i].vz -= dz * cm
      bodies[j].vx += dx * bm
      bodies[j].vy += dy * bm
      bodies[j].vz += dz * bm
  for b in bodies.mitems:
    b.x += dt * b.vx
    b.y += dt * b.vy
    b.z += dt * b.vz

proc energy(): float =
  var e = 0.0
  for i in 0 ..< bodies.len:
    let b = bodies[i]
    e += 0.5 * b.mass * (b.vx * b.vx + b.vy * b.vy + b.vz * b.vz)
    for j in i + 1 ..< bodies.len:
      let c = bodies[j]
      let dx = b.x - c.x
      let dy = b.y - c.y
      let dz = b.z - c.z
      e -= (b.mass * c.mass) / sqrt(dx * dx + dy * dy + dz * dz)
  e

proc offsetMomentum() =
  var px, py, pz = 0.0
  for b in bodies:
    px += b.vx * b.mass
    py += b.vy * b.mass
    pz += b.vz * b.mass
  bodies[0].vx = -px / solarMass
  bodies[0].vy = -py / solarMass
  bodies[0].vz = -pz / solarMass

let n = if paramCount() > 0: parseInt(paramStr(1)) else: 1000
offsetMomentum()
stdout.write &"{energy():.9f}\n"
for i in 1 .. n:
  advance(0.01)
stdout.write &"{energy():.9f}\n"
