// regex-redux: match and replace DNA patterns with System.Text.RegularExpressions.

using System;
using System.IO;
using System.Text;
using System.Text.RegularExpressions;

string[] variants =
[
    "agggtaaa|tttaccct",
    "[cgt]gggtaaa|tttaccc[acg]",
    "a[act]ggtaaa|tttacc[agt]t",
    "ag[act]gtaaa|tttac[agt]ct",
    "agg[act]taaa|ttta[agt]cct",
    "aggg[acg]aaa|ttt[cgt]ccct",
    "agggt[cgt]aa|tt[acg]accct",
    "agggta[cgt]a|t[acg]taccct",
    "agggtaa[cgt]|[acg]ttaccct",
];

(string Pattern, string Replacement)[] subst =
[
    ("tHa[Nt]", "<4>"),
    ("aND|caN|Ha[DS]|WaS", "<3>"),
    ("a[NSt]|BY", "<2>"),
    ("<[^>]*>", "|"),
    (@"\|[^|][^|]*\|", "-"),
];

static Regex Compile(string pattern) => new(pattern, RegexOptions.Compiled);

string input = new StreamReader(Console.OpenStandardInput(), Encoding.Latin1).ReadToEnd();
string seq = Compile(">.*\n|\n").Replace(input, "");

foreach (string v in variants)
    Console.Write($"{v} {Compile(v).Count(seq)}\n");

string text = seq;
foreach (var (pattern, replacement) in subst)
    text = Compile(pattern).Replace(text, replacement);
Console.Write($"\n{input.Length}\n{seq.Length}\n{text.Length}\n");
