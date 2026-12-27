// spectral-norm: the spectral norm of an infinite matrix, by the power method.

using System;

int n = args.Length > 0 ? int.Parse(args[0]) : 100;
double[] u = new double[n], v = new double[n], tmp = new double[n];
Array.Fill(u, 1.0);
for (int i = 0; i < 10; i++)
{
    MultAtAv(u, v, tmp);
    MultAtAv(v, u, tmp);
}
double vbv = 0.0, vv = 0.0;
for (int i = 0; i < n; i++)
{
    vbv += u[i] * v[i];
    vv += v[i] * v[i];
}
Console.Write($"{Math.Sqrt(vbv / vv):F9}\n");

static double A(int i, int j) => 1.0 / ((i + j) * (i + j + 1) / 2 + i + 1);

static void MultAv(double[] v, double[] av)
{
    for (int i = 0; i < av.Length; i++)
    {
        double sum = 0.0;
        for (int j = 0; j < v.Length; j++)
            sum += A(i, j) * v[j];
        av[i] = sum;
    }
}

static void MultAtv(double[] v, double[] atv)
{
    for (int i = 0; i < atv.Length; i++)
    {
        double sum = 0.0;
        for (int j = 0; j < v.Length; j++)
            sum += A(j, i) * v[j];
        atv[i] = sum;
    }
}

static void MultAtAv(double[] v, double[] atav, double[] tmp)
{
    MultAv(v, tmp);
    MultAtv(tmp, atav);
}
