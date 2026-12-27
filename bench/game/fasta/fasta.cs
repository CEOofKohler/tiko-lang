// fasta: generate DNA sequences by copying and by weighted random selection.

using System;
using System.IO;

static class Fasta
{
    const int Line = 60;
    const int IM = 139968;
    const int IA = 3877;
    const int IC = 29573;

    static readonly byte[] Alu = (
        "GGCCGGGCGCGGTGGCTCACGCCTGTAATCCCAGCACTTTGG"u8 +
        "GAGGCCGAGGCGGGCGGATCACCTGAGGTCAGGAGTTCGAGA"u8 +
        "CCAGCCTGGCCAACATGGTGAAACCCCGTCTCTACTAAAAAT"u8 +
        "ACAAAAATTAGCCGGGCGTGGTGGCGCGCGCCTGTAATCCCA"u8 +
        "GCTACTCGGGAGGCTGAGGCAGGAGAATCGCTTGAACCCGGG"u8 +
        "AGGCGGAGGTTGCAGTGAGCCGAGATCGCGCCACTGCACTCC"u8 +
        "AGCCTGGGCGACAGAGCGAGACTCCGTCTCAAAAA"u8).ToArray();

    static readonly (char C, double P)[] Iub =
    [
        ('a', 0.27), ('c', 0.12), ('g', 0.12), ('t', 0.27),
        ('B', 0.02), ('D', 0.02), ('H', 0.02), ('K', 0.02),
        ('M', 0.02), ('N', 0.02), ('R', 0.02), ('S', 0.02),
        ('V', 0.02), ('W', 0.02), ('Y', 0.02),
    ];

    static readonly (char C, double P)[] HomoSapiens =
    [
        ('a', 0.3029549426680), ('c', 0.1979883004921),
        ('g', 0.1975473066391), ('t', 0.3015094502008),
    ];

    static int seed = 42;

    static double Rnd()
    {
        seed = (seed * IA + IC) % IM;
        return 1.0 * seed / IM;
    }

    static void RepeatFasta(Stream output, byte[] s, int n)
    {
        byte[] doubled = [.. s, .. s.AsSpan(0, Line)];
        byte[] line = new byte[Line + 1];
        int pos = 0;
        while (n > 0)
        {
            int count = Math.Min(n, Line);
            doubled.AsSpan(pos, count).CopyTo(line);
            line[count] = (byte)'\n';
            output.Write(line, 0, count + 1);
            pos += count;
            if (pos > s.Length)
                pos -= s.Length;
            n -= count;
        }
    }

    static void RandomFasta(Stream output, (char C, double P)[] table, int n)
    {
        double[] cum = new double[table.Length];
        byte[] letters = new byte[table.Length];
        double p = 0.0;
        for (int i = 0; i < table.Length; i++)
        {
            p += table[i].P;
            cum[i] = p;
            letters[i] = (byte)table[i].C;
        }
        int last = table.Length - 1;
        byte[] line = new byte[Line + 1];
        while (n > 0)
        {
            int count = Math.Min(n, Line);
            for (int i = 0; i < count; i++)
            {
                double r = Rnd();
                int j = 0;
                while (j < last && r >= cum[j])
                    j++;
                line[i] = letters[j];
            }
            line[count] = (byte)'\n';
            output.Write(line, 0, count + 1);
            n -= count;
        }
    }

    static void Main(string[] args)
    {
        int n = args.Length > 0 ? int.Parse(args[0]) : 1000;
        using var output = new BufferedStream(Console.OpenStandardOutput(), 1 << 16);
        output.Write(">ONE Homo sapiens alu\n"u8);
        RepeatFasta(output, Alu, n * 2);
        output.Write(">TWO IUB ambiguity codes\n"u8);
        RandomFasta(output, Iub, n * 3);
        output.Write(">THREE Homo sapiens frequency\n"u8);
        RandomFasta(output, HomoSapiens, n * 5);
    }
}
