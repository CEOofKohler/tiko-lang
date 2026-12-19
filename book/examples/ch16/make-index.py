#!/usr/bin/env python3
"""Make index/, the package index chapter 16's listings use, from packages/.

    python examples/ch16/make-index.py        (from book/)

packages/<name>-<version>/ is one published version of acme/<name>: its tiko.toml gives the
name, version, description, keywords and dependencies. index/ has what an index served over
https has: an entry per package, search.toml, and here the archives too, beside them. The tree
hashes are computed with hashlib, not by tiko, so tiko checks them when it fetches.
Committed, like the archives: run it again only after changing packages/.
"""
import gzip
import hashlib
import io
import shutil
import tarfile
import tomllib
from pathlib import Path

HERE = Path(__file__).resolve().parent
OUT = HERE / "index"
OWNER = "acme"
YANKED = {("money", "1.2.0")}


def tree_id(files):
    """sha256-tree1: sha256sum's lines, in path order, hashed again."""
    lines = b"".join(hashlib.sha256(files[p]).hexdigest().encode() + b"  " + p.encode() + b"\n"
                     for p in sorted(files))
    return "sha256-tree1:" + hashlib.sha256(lines).hexdigest()


def targz(top, files):
    bio = io.BytesIO()
    with tarfile.open(fileobj=bio, mode="w", format=tarfile.PAX_FORMAT) as t:
        for p in sorted(files):
            ti = tarfile.TarInfo(f"{top}/{p}")
            ti.size, ti.mode, ti.mtime = len(files[p]), 0o644, 0
            t.addfile(ti, io.BytesIO(files[p]))
    return gzip.compress(bio.getvalue(), compresslevel=6, mtime=0)


def put(rel, data):
    p = OUT / rel
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_bytes(data if isinstance(data, bytes) else data.encode("utf-8"))


def main():
    shutil.rmtree(OUT, ignore_errors=True)
    packages = {}
    for d in sorted((HERE / "packages").iterdir()):
        # LF whatever the checkout did: the hash is of these bytes.
        files = {p.relative_to(d).as_posix(): p.read_bytes().replace(b"\r\n", b"\n")
                 for p in d.rglob("*") if p.is_file()}
        m = tomllib.loads(files["tiko.toml"].decode("utf-8"))
        name, ver = m["package"]["name"], m["package"]["version"]
        assert d.name == f"{name}-{ver}", d.name
        arc = f"archives/{OWNER}-{name}-{ver}.tar.gz"
        put(arc, targz(d.name, files))
        e = f'\n[[version]]\nv = "{ver}"\ntiko = "{m["package"]["tiko"]}"\nsource = "{arc}"\ntree = "{tree_id(files)}"\n'
        deps = ", ".join(f'{k} = "{v["pkg"]}@{v["version"]}"' for k, v in m.get("dependencies", {}).items())
        if deps:
            e += f"deps = {{ {deps} }}\n"
        if (name, ver) in YANKED:
            e += "yanked = true\n"
        packages.setdefault(name, []).append((tuple(map(int, ver.split("."))), ver, e, m["package"]))
    search = []
    for name in sorted(packages):
        vs = sorted(packages[name])
        put(f"packages/{OWNER}/{name}.toml", f'[package]\nname = "{OWNER}/{name}"\n' + "".join(v[2] for v in vs))
        _, ver, _, pk = [v for v in vs if (name, v[1]) not in YANKED][-1]
        kw = ", ".join(f'"{k}"' for k in pk["keywords"])
        search.append(f'[[package]]\nname = "{OWNER}/{name}"\ndescription = "{pk["description"]}"\n'
                      f'keywords = [{kw}]\nlatest = "{ver}"\n')
    put("search.toml", "\n".join(search))
    put("config.toml", '[index]\nname = "book"\n')
    print(f"make-index: {sum(map(len, packages.values()))} versions of {len(packages)} packages in {OUT}")


if __name__ == "__main__":
    main()
