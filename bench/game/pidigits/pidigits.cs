// pidigits: the digits of pi, by the unbounded spigot algorithm on BigInteger.

using System;
using System.IO;
using System.Numerics;

int n = args.Length > 0 ? int.Parse(args[0]) : 30;
BigInteger acc = 0, den = 1, num = 1;
using var output = new StreamWriter(Console.OpenStandardOutput());
string digits = "";
int k = 0;
for (int i = 0; i < n;)
{
    NextTerm(++k);
    if (num > acc)
        continue;
    int d = ExtractDigit(3);
    if (d != ExtractDigit(4))
        continue;
    digits += (char)('0' + d);
    i++;
    if (digits.Length == 10 || i == n)
    {
        output.Write($"{digits,-10}\t:{i}\n");
        digits = "";
    }
    EliminateDigit(d);
}

int ExtractDigit(int nth) => (int)((num * nth + acc) / den);

void EliminateDigit(int d)
{
    acc = (acc - den * d) * 10;
    num *= 10;
}

void NextTerm(int k)
{
    int k2 = k * 2 + 1;
    acc = (acc + num * 2) * k2;
    den *= k2;
    num *= k;
}
