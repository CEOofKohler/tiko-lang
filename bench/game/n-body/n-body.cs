// n-body: integrate the orbits of the Jovian planets.

using System;

static class NBody
{
    const double SolarMass = 4 * Math.PI * Math.PI;
    const double DaysPerYear = 365.24;

    struct Body(double x, double y, double z, double vx, double vy, double vz, double mass)
    {
        public double X = x, Y = y, Z = z;
        public double Vx = vx * DaysPerYear, Vy = vy * DaysPerYear, Vz = vz * DaysPerYear;
        public double Mass = mass * SolarMass;
    }

    static readonly Body[] bodies =
    [
        new(0, 0, 0, 0, 0, 0, 1),
        new(4.84143144246472090e+00, -1.16032004402742839e+00, -1.03622044471123109e-01,
            1.66007664274403694e-03, 7.69901118419740425e-03, -6.90460016972063023e-05,
            9.54791938424326609e-04),
        new(8.34336671824457987e+00, 4.12479856412430479e+00, -4.03523417114321381e-01,
            -2.76742510726862411e-03, 4.99852801234917238e-03, 2.30417297573763929e-05,
            2.85885980666130812e-04),
        new(1.28943695621391310e+01, -1.51111514016986312e+01, -2.23307578892655734e-01,
            2.96460137564761618e-03, 2.37847173959480950e-03, -2.96589568540237556e-05,
            4.36624404335156298e-05),
        new(1.53796971148509165e+01, -2.59193146099879641e+01, 1.79258772950371181e-01,
            2.68067772490389322e-03, 1.62824170038242295e-03, -9.51592254519715870e-05,
            5.15138902046611451e-05),
    ];

    static void Advance(Body[] bodies, double dt)
    {
        for (int i = 0; i < bodies.Length; i++)
        {
            ref Body b = ref bodies[i];
            for (int j = i + 1; j < bodies.Length; j++)
            {
                ref Body c = ref bodies[j];
                double dx = b.X - c.X, dy = b.Y - c.Y, dz = b.Z - c.Z;
                double d2 = dx * dx + dy * dy + dz * dz;
                double mag = dt / (d2 * Math.Sqrt(d2));
                double bm = b.Mass * mag, cm = c.Mass * mag;
                b.Vx -= dx * cm;
                b.Vy -= dy * cm;
                b.Vz -= dz * cm;
                c.Vx += dx * bm;
                c.Vy += dy * bm;
                c.Vz += dz * bm;
            }
        }
        for (int i = 0; i < bodies.Length; i++)
        {
            ref Body b = ref bodies[i];
            b.X += dt * b.Vx;
            b.Y += dt * b.Vy;
            b.Z += dt * b.Vz;
        }
    }

    static double Energy(Body[] bodies)
    {
        double e = 0.0;
        for (int i = 0; i < bodies.Length; i++)
        {
            ref Body b = ref bodies[i];
            e += 0.5 * b.Mass * (b.Vx * b.Vx + b.Vy * b.Vy + b.Vz * b.Vz);
            for (int j = i + 1; j < bodies.Length; j++)
            {
                ref Body c = ref bodies[j];
                double dx = b.X - c.X, dy = b.Y - c.Y, dz = b.Z - c.Z;
                e -= (b.Mass * c.Mass) / Math.Sqrt(dx * dx + dy * dy + dz * dz);
            }
        }
        return e;
    }

    static void OffsetMomentum(Body[] bodies)
    {
        double px = 0.0, py = 0.0, pz = 0.0;
        foreach (ref Body b in bodies.AsSpan())
        {
            px += b.Vx * b.Mass;
            py += b.Vy * b.Mass;
            pz += b.Vz * b.Mass;
        }
        bodies[0].Vx = -px / SolarMass;
        bodies[0].Vy = -py / SolarMass;
        bodies[0].Vz = -pz / SolarMass;
    }

    static void Main(string[] args)
    {
        int n = args.Length > 0 ? int.Parse(args[0]) : 1000;
        OffsetMomentum(bodies);
        Console.Write($"{Energy(bodies):F9}\n");
        for (int i = 0; i < n; i++)
            Advance(bodies, 0.01);
        Console.Write($"{Energy(bodies):F9}\n");
    }
}
