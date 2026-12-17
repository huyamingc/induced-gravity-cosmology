#!/usr/bin/env python3
"""Count particle-level Feynman graphs in FeynArts InputForm dumps (trial χff model)."""
import re
from collections import Counter
from pathlib import Path


def count(path):
    s = Path(path).read_text(encoding="utf-8")
    tops = [m.start() for m in re.finditer(r"Topology\[\d+\]\[", s)]
    counts = Counter()
    for ti, start in enumerate(tops, 1):
        end = tops[ti] if ti < len(tops) else len(s)
        block = s[start:end]
        # particle-level graphs appear as FeynmanGraph[n, { ... }] inside Particles == ...
        # Number of "Particles ==" markers is the robust count (one per inserted graph).
        n = len(re.findall(r"Particles ==", block))
        counts[ti] = n
    return len(tops), sum(counts.values()), dict(counts)


for f in ["smchi_diags1.input.txt", "smchi_ff_diags1.input.txt", "smchi_ff_diags1_nowf.input.txt"]:
    t, n, c = count(Path("wolfram/results") / f)
    print(f, "topology blocks", t, "particle graphs", n)
    print("  per block:", c)
