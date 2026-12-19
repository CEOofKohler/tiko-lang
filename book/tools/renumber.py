#!/usr/bin/env python3
"""Make room for a new chapter: chapters N and later move up one, everywhere they are named.

    python tools/renumber.py --insert 24            move 24..last to 25..last+1
    python tools/renumber.py --insert 24 --dry-run  say what would change, change nothing
    python tools/renumber.py --check                links, includes and solutions all resolve

Run from book/. It renames with `git mv`, so the history follows each file:
  src/chNN-*.md, src/img/chNN-*, examples/chNN/ (its solutions/exNN-MM.* renamed too)
and rewrites every reference, in one pass per file so that nothing moves twice:
  chNN (paths, slugs, anchors), exNN-MM (solution ids), "Chapter NN" / "Chapters NN and MM",
  book.yaml's `{ n: NN, ... }` rows, SUMMARY.md's "- [NN. Title]" labels
in book/, by-example/, wiki/, build/ and lib/rt's C sources -- never in a vendor/ tree.

book.toml's [output.html.redirect] keeps every old URL working: an existing entry keeps its key
(an older numbering) and only its target moves, and one entry per moved page is appended.

THE NEW CHAPTER ITSELF is not made here: its file, its SUMMARY.md line and its book.yaml row
are the chapter's own commit. Kept as a script because a renumbering commit touches every later
chapter: on a branch that waits, it is dropped and run again on fresh master, never rebased.
Precedent: e789c7634 (a chapter 2 inserted by hand, 2026-10-30).
"""
from __future__ import annotations

import argparse
import re
import subprocess
import sys
from pathlib import Path

BOOK = Path(__file__).resolve().parents[1]
ROOT = BOOK.parent
SCOPES = ["book", "by-example", "wiki", "build", "lib/rt/src/c"]
TEXT_EXT = {".md", ".tiko", ".bas", ".bi", ".ti", ".out", ".meta", ".args", ".stdin", ".exit", ".steps",
            ".yaml", ".yml", ".toml", ".typ", ".py", ".sh", ".c", ".h", ".txt", ".tsv", ""}
GENERATED = {"book/src/appendix-G-solutions.md"}       # gen_solutions.py writes it: regenerate

REF = re.compile(
    r"(?<![A-Za-z0-9])ch(?P<ch>\d\d)(?!\d)"
    r"|(?<![A-Za-z0-9])ex(?P<ex>\d\d)-(?P<exm>\d\d)(?!\d)"
    r"|(?P<word>\b[Cc]hapters?\s+)(?P<cn>\d{1,2})(?!\d)"
    r"(?P<more>(?:\s*(?:,|and|or|to|\u2013|\u2014)\s*\d{1,2}(?!\d))*)"
    r"|(?P<yaml>\{\s*n:\s*)(?P<yn>\d\d)(?!\d)")
SUMMARY_LABEL = re.compile(r"^(?P<pre>- \[)(?P<n>\d{1,2})(?P<post>\. )", re.M)    # "- [24. Containers]"
REDIRECT = re.compile(r'^(?P<key>\s*"[^"]*"\s*=\s*")(?P<target>[^"]*)(?P<rest>".*)$')


def git(*args: str, capture: bool = True) -> str:
    r = subprocess.run(["git", *args], cwd=ROOT, capture_output=capture, text=True, encoding="utf-8")
    if r.returncode != 0:
        sys.exit(f"renumber: git {' '.join(args)} failed: {r.stderr.strip()}")
    return r.stdout if capture else ""


def last_chapter() -> int:
    """The highest chapter file: book.yaml's rows can lag (no row for the last chapter)."""
    return max(int(p.name[2:4]) for p in (BOOK / "src").glob("ch[0-9][0-9]-*.md"))


class Shift:
    def __init__(self, first: int, last: int):
        self.first, self.last = first, last

    def n(self, v: int) -> int:
        return v + 1 if self.first <= v <= self.last else v

    def num(self, s: str) -> str:
        """s moved, keeping its width; a number outside the range comes back as written."""
        v = int(s)
        return f"{v + 1:0{len(s)}d}" if self.first <= v <= self.last else s

    def dd(self, s: str) -> str:
        return self.num(s)

    def sub(self, m: re.Match) -> str:
        if m.group("ch") is not None:
            return "ch" + self.dd(m.group("ch"))
        if m.group("ex") is not None:
            return f"ex{self.dd(m.group('ex'))}-{m.group('exm')}"
        if m.group("word") is not None:
            more = re.sub(r"\d{1,2}(?!\d)", lambda k: self.num(k.group(0)), m.group("more"))
            return f"{m.group('word')}{self.num(m.group('cn'))}{more}"
        return m.group("yaml") + self.dd(m.group("yn"))

    def text(self, s: str) -> str:
        return REF.sub(self.sub, s)


def scoped_files() -> list[str]:
    out = []
    for f in git("ls-files", "-z", "--", *SCOPES).split("\0"):
        if not f or "/vendor/" in f or f in GENERATED:
            continue
        if Path(f).suffix.lower() in TEXT_EXT:
            out.append(f)
    return out


def moves(sh: Shift) -> list[tuple[str, str]]:
    """(old, new) paths, the highest chapter first so no target is still occupied."""
    pairs = []
    for n in range(sh.last, sh.first - 1, -1):
        for p in sorted((BOOK / "src").glob(f"ch{n:02d}-*.md")) + sorted((BOOK / "src" / "img").glob(f"ch{n:02d}-*")):
            pairs.append((str(p.relative_to(ROOT)), str(p.with_name(f"ch{n + 1:02d}" + p.name[4:]).relative_to(ROOT))))
        ex = BOOK / "examples" / f"ch{n:02d}"
        if ex.is_dir():
            pairs.append((str(ex.relative_to(ROOT)), str(ex.with_name(f"ch{n + 1:02d}").relative_to(ROOT))))
    return [(a.replace("\\", "/"), b.replace("\\", "/")) for a, b in pairs]


def solution_moves(sh: Shift) -> list[tuple[str, str]]:
    pairs = []
    for n in range(sh.last, sh.first - 1, -1):
        sol = BOOK / "examples" / f"ch{n + 1:02d}" / "solutions"
        for p in sorted(sol.glob(f"ex{n:02d}-*")) if sol.is_dir() else []:
            pairs.append((str(p.relative_to(ROOT)).replace("\\", "/"),
                          str(p.with_name(f"ex{n + 1:02d}" + p.name[4:]).relative_to(ROOT)).replace("\\", "/")))
    return pairs


def rewrite_toml(s: str, sh: Shift) -> str:
    """Redirect entries: the key is an old URL and stays; only the target moves."""
    out, inside = [], False
    for line in s.split("\n"):
        if line.startswith("["):
            inside = line.strip() == "[output.html.redirect]"
        m = REDIRECT.match(line) if inside else None
        if m:
            target = sh.text(m.group("target"))
            if m.group("key").strip().startswith(f'"/{target}"'):
                print(f"renumber: dropped {line.strip()}: its URL is that chapter's again")
                continue
            out.append(m.group("key") + target + m.group("rest"))
        else:
            out.append(line if inside else sh.text(line))
    return "\n".join(out)


def add_redirects(s: str, sh: Shift, pages: list[tuple[str, str]]) -> str:
    keys = set(re.findall(r'^\s*"([^"]*)"\s*=', s, re.M))
    lines = s.split("\n")
    at = max(i for i, l in enumerate(lines) if REDIRECT.match(l)) + 1
    new = [f'# Chapter {sh.first} was inserted and every later chapter moved up one (tools/renumber.py).']
    for old, nw in pages:
        key = "/" + Path(old).with_suffix(".html").name
        if key in keys:
            sys.exit(f"renumber: book.toml already redirects {key}")
        new.append(f'"{key}" = "{Path(nw).with_suffix(".html").name}"')
    return "\n".join(lines[:at] + new + lines[at:])


def insert(first: int, dry: bool) -> None:
    last = last_chapter()
    sh = Shift(first, last)
    pages = [(a, b) for a, b in moves(sh) if a.startswith("book/src/ch") and a.endswith(".md")]
    files = scoped_files()
    changed = {}
    for f in files:
        p = ROOT / f
        try:
            s = p.read_bytes().decode("utf-8")
        except UnicodeDecodeError:
            continue
        t = rewrite_toml(s, sh) if f == "book/book.toml" else sh.text(s)
        if f == "book/src/SUMMARY.md":
            t = SUMMARY_LABEL.sub(lambda m: m.group("pre") + sh.num(m.group("n")) + m.group("post"), t)
        if f == "book/book.toml":
            t = add_redirects(t, sh, sorted(pages))
        if t != s:
            changed[f] = t
    print(f"renumber: chapters {first}..{last} -> {first + 1}..{last + 1}: "
          f"{len(moves(sh))} moves, {len(changed)} files rewritten")
    outs = sorted(f for f in changed if f.endswith(".out"))
    if outs:
        print("renumber: expected outputs changed -- check each is a path, not a program's own text:")
        for f in outs:
            print("   ", f)
    if dry:
        for f in sorted(changed):
            print("   ", f)
        return
    for f, t in changed.items():                       # rewrite in place, then move
        (ROOT / f).write_bytes(t.encode("utf-8"))
    for a, b in moves(sh):
        git("mv", a, b)
    for a, b in solution_moves(sh):
        git("mv", a, b)
    print("renumber: done. Next: python tools/gen_solutions.py, then python tools/renumber.py --check")


def check() -> int:
    bad = []
    src = BOOK / "src"
    mds = {p.name for p in src.glob("*.md")}
    toml = (BOOK / "book.toml").read_text(encoding="utf-8")
    redirect_keys = {k.lstrip("/") for k in re.findall(r'^\s*"([^"]*)"\s*=', toml, re.M)}
    for k, v in re.findall(r'^\s*"([^"]*)"\s*=\s*"([^"]*)"', toml, re.M):
        if v.endswith(".html") and v[:-5] + ".md" not in mds:
            bad.append(f"book.toml: {k} -> {v}, which is no chapter")
        if k.lstrip("/")[:-5] + ".md" in mds:
            bad.append(f"book.toml: {k} redirects a page that exists")
    for f in scoped_files():
        p = ROOT / f
        try:
            s = p.read_text(encoding="utf-8")
        except UnicodeDecodeError:
            continue
        for inc in re.findall(r"\{\{#include\s+([^}\s:]+)", s):
            if not (p.parent / inc).resolve().exists():
                bad.append(f"{f}: include {inc} is missing")
        if f == "book/book.toml":
            continue
        for slug in re.findall(r"(?<![A-Za-z0-9/])(ch\d\d-[a-z0-9-]+)\.(?:md|html)", s):
            if slug + ".md" not in mds and slug + ".html" not in redirect_keys:
                bad.append(f"{f}: {slug} is no chapter")
    for m in re.finditer(r'\{solution="ex(\d\d)-(\d\d)"\}', "".join(p.read_text(encoding="utf-8") for p in src.glob("ch*.md"))):
        d = BOOK / "examples" / f"ch{m.group(1)}" / "solutions"
        if not list(d.glob(f"ex{m.group(1)}-{m.group(2)}.*")):
            bad.append(f"solution ex{m.group(1)}-{m.group(2)} has no file")
    for line in bad:
        print("renumber --check:", line)
    print(f"renumber --check: {len(bad)} problems")
    return 1 if bad else 0


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--insert", type=int, metavar="N")
    ap.add_argument("--dry-run", action="store_true")
    ap.add_argument("--check", action="store_true")
    a = ap.parse_args()
    if a.insert:
        insert(a.insert, a.dry_run)
    if a.check:
        sys.exit(check())
    if not a.insert and not a.check:
        ap.print_help()


if __name__ == "__main__":
    main()
