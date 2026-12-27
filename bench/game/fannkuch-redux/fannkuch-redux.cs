// fannkuch-redux: the most pancake flips over all permutations of 0..n-1.

using System;

int n = args.Length > 0 ? int.Parse(args[0]) : 7;
var (checksum, maxFlips) = Fannkuch(n);
Console.Write($"{checksum}\nPfannkuchen({n}) = {maxFlips}\n");

static (int Checksum, int MaxFlips) Fannkuch(int n)
{
    int[] perm = new int[n], perm1 = new int[n], count = new int[n];
    int maxFlips = 0, permCount = 0, checksum = 0, r = n;
    for (int i = 0; i < n; i++)
        perm1[i] = i;
    for (;;)
    {
        while (r != 1)
        {
            count[r - 1] = r;
            r--;
        }
        for (int i = 0; i < n; i++)
            perm[i] = perm1[i];
        int flips = 0;
        int k;
        while ((k = perm[0]) != 0)
        {
            int k2 = (k + 1) >> 1;
            for (int i = 0; i < k2; i++)
                (perm[i], perm[k - i]) = (perm[k - i], perm[i]);
            flips++;
        }
        maxFlips = Math.Max(maxFlips, flips);
        checksum += permCount % 2 == 0 ? flips : -flips;
        for (;;)
        {
            if (r == n)
                return (checksum, maxFlips);
            int perm0 = perm1[0];
            for (int i = 0; i < r; i++)
                perm1[i] = perm1[i + 1];
            perm1[r] = perm0;
            count[r]--;
            if (count[r] > 0)
                break;
            r++;
        }
        permCount++;
    }
}
