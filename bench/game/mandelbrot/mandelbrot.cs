// mandelbrot: the Mandelbrot set as a 1-bit portable bitmap.

using System;
using System.Text;

int n = args.Length > 0 ? int.Parse(args[0]) : 200;
byte[] pixels = Render(n, n);
using var output = Console.OpenStandardOutput();
output.Write(Encoding.ASCII.GetBytes($"P4\n{n} {n}\n"));
output.Write(pixels);

static byte[] Render(int w, int h)
{
    int rowBytes = (w + 7) / 8;
    byte[] pixels = new byte[rowBytes * h];
    int p = 0;
    for (int y = 0; y < h; y++)
    {
        double ci = 2.0 * y / h - 1.0;
        int acc = 0, bits = 0;
        for (int x = 0; x < w; x++)
        {
            double cr = 2.0 * x / w - 1.5;
            double zr = 0.0, zi = 0.0, tr = 0.0, ti = 0.0;
            int i = 0;
            while (i < 50 && tr + ti <= 4.0)
            {
                zi = (zr + zr) * zi + ci;
                zr = tr - ti + cr;
                tr = zr * zr;
                ti = zi * zi;
                i++;
            }
            acc = (acc << 1) | (tr + ti <= 4.0 ? 1 : 0);
            bits++;
            if (bits == 8)
            {
                pixels[p++] = (byte)acc;
                acc = 0;
                bits = 0;
            }
        }
        if (bits > 0)
            pixels[p++] = (byte)(acc << (8 - bits));
    }
    return pixels;
}
