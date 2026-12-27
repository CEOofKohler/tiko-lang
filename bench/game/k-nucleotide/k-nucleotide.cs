// k-nucleotide: count every k-nucleotide of the third sequence, k = 1 2 3 4 6 12 18.

using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Runtime.InteropServices;

var stdin = new MemoryStream();
Console.OpenStandardInput().CopyTo(stdin);
Span<byte> input = stdin.GetBuffer().AsSpan(0, (int)stdin.Length);
// the sequence after the ">THREE" header line, upper-cased, newlines dropped
int i = 0;
while (!input[i..].StartsWith(">THREE"u8))
    i += input[i..].IndexOf((byte)'\n') + 1;
i += input[i..].IndexOf((byte)'\n') + 1;
int n = 0;
for (; i < input.Length; i++)
    if (input[i] != '\n')
        input[n++] = (byte)(input[i] & ~0x20);
ReadOnlySpan<byte> seq = input[..n];

WriteFrequencies(seq, 1);
WriteFrequencies(seq, 2);
foreach (string frag in (string[])["GGT", "GGTA", "GGTATT", "GGTATTTTAATT", "GGTATTTTAATTTATAGT"])
    WriteCount(seq, frag);

static ulong CodeOf(int c) => c switch { 'A' => 0, 'C' => 1, 'G' => 2, _ => 3 };

static Dictionary<ulong, uint> CountAll(ReadOnlySpan<byte> seq, int k)
{
    var counts = new Dictionary<ulong, uint>();
    ulong mask = (1ul << (2 * k)) - 1;
    ulong key = 0;
    foreach (byte c in seq[..(k - 1)])
        key = (key << 2) | CodeOf(c);
    foreach (byte c in seq[(k - 1)..])
    {
        key = ((key << 2) | CodeOf(c)) & mask;
        CollectionsMarshal.GetValueRefOrAddDefault(counts, key, out _)++;
    }
    return counts;
}

static void WriteFrequencies(ReadOnlySpan<byte> seq, int k)
{
    int total = seq.Length - k + 1;
    foreach (var (key, count) in CountAll(seq, k).OrderByDescending(e => e.Value).ThenBy(e => e.Key))
    {
        string name = string.Concat(Enumerable.Range(0, k).Select(j => "ACGT"[(int)(key >> (2 * (k - 1 - j))) & 3]));
        Console.Write($"{name} {100.0 * count / total:F3}\n");
    }
    Console.Write("\n");
}

static void WriteCount(ReadOnlySpan<byte> seq, string frag)
{
    var counts = CountAll(seq, frag.Length);
    ulong key = 0;
    foreach (char c in frag)
        key = (key << 2) | CodeOf(c);
    Console.Write($"{counts.GetValueOrDefault(key)}\t{frag}\n");
}
