#!/usr/bin/env python3
"""Summarize the serialized FeynArts one-loop insertion list."""
from pathlib import Path
import re
from collections import Counter, defaultdict

ROOT = Path(__file__).resolve().parent
s = (ROOT / "smchi_diags1.input.txt").read_text(encoding="utf-8")


def closing(s: str, i: int, op: str = "[", cl: str = "]") -> int:
    assert s[i] == op
    d = 0
    for k in range(i, len(s)):
        if s[k] == op:
            d += 1
        elif s[k] == cl:
            d -= 1
            if d == 0:
                return k
    raise ValueError("unbalanced")


# Top-level topology blocks: the serialized form has one Topology[...] per
# top-level diagram, starting after the TopologyList[...][ wrapper.
tops = [m.start() for m in re.finditer(r"Topology\[\d+\]\[", s)]
particle_graphs: list[dict] = []
for ti, start in enumerate(tops):
    # The propagated topology is followed by "-> Insertions[Generic][...]"
    # at the same level.  Use everything up to the next top-level Topology.
    block = s[start : tops[ti + 1] if ti + 1 < len(tops) else len(s)]
    i = 0
    while True:
        k = block.find("Particles ==", i)
        if k < 0:
            break
        # preceding FeynmanGraph[n,
        prefix = block[:k]
        m = re.search(r"FeynmanGraph\[(\d+),\s*$", prefix)
        if not m:
            i = k + 1
            continue
        j = block.index("[", k)
        close = closing(block, j)
        body = block[j + 1 : close]
        fields = dict(re.findall(r"Field\[(\d+)\] -> ([^,\]]+(?:\[[^\]]*\])?)\s*(?:,|$)", body))
        # Regex above is only for display robustness; retain the raw body.
        particle_graphs.append(
            {
                "topology_block": ti + 1,
                "graph_index": int(m.group(1)),
                "particle_index": int(re.search(r"Particles == (\d+)", block[k:j]).group(1)),
                "fields_raw": body,
            }
        )
        i = close + 1

print("topology blocks:", len(tops))
print("particle-level graphs:", len(particle_graphs))
bytop = Counter(g["topology_block"] for g in particle_graphs)
print("per topology block:", dict(sorted(bytop.items())))
for n, g in enumerate(particle_graphs, 1):
    body = g["fields_raw"]
    print(f"{n:3d} top={g['topology_block']:2d} graph={g['graph_index']:2d} {body}")
