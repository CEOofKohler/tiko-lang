// reverse-complement: write the reverse complement of each DNA sequence.

using System;
using System.IO;

const int Line = 60;

byte[] comp = new byte[256];
for (int k = 0; k < 256; k++)
    comp[k] = (byte)k;
const string From = "ACBDGHKMNSRUTWVYacbdghkmnsrutwvy";
const string To = "TGVHCDMKNSYAAWBRTGVHCDMKNSYAAWBR";
for (int k = 0; k < From.Length; k++)
    comp[From[k]] = (byte)To[k];

var stdin = new MemoryStream();
Console.OpenStandardInput().CopyTo(stdin);
ReadOnlySpan<byte> input = stdin.GetBuffer().AsSpan(0, (int)stdin.Length);
byte[] output = new byte[input.Length + input.Length / Line + 2];
int length = Convert(input, output, comp);
using var stdout = Console.OpenStandardOutput();
stdout.Write(output, 0, length);

static int Convert(ReadOnlySpan<byte> input, byte[] output, byte[] comp)
{
    byte[] seq = new byte[input.Length];
    int o = 0;
    int i = 0;
    while (i < input.Length)
    {
        // header line, copied as is
        int start = i;
        while (i < input.Length && input[i] != '\n')
            i++;
        input[start..i].CopyTo(output.AsSpan(o));
        o += i - start;
        output[o++] = (byte)'\n';
        i++;
        // sequence lines up to the next header, newlines dropped
        int s = 0;
        while (i < input.Length && input[i] != '>')
        {
            if (input[i] != '\n')
                seq[s++] = input[i];
            i++;
        }
        // reversed and complemented, Line to a line
        int col = 0;
        while (s > 0)
        {
            output[o++] = comp[seq[--s]];
            if (++col == Line)
            {
                output[o++] = (byte)'\n';
                col = 0;
            }
        }
        if (col > 0)
            output[o++] = (byte)'\n';
    }
    return o;
}
