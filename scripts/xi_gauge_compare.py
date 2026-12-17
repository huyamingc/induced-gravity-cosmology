#!/usr/bin/env python3
"""Compare the 41-diagram partial amplitude at R_xi=1 (Feynman) and R_xi=2."""
import json
import re
from pathlib import Path


def cpx(s):
    t = s.replace(" ", "").replace("*^", "e").replace("I", "j").replace("*j", "j")
    return complex(t)


def read(fn, pre):
    s = Path("wolfram/logs", fn).read_text(encoding="utf-16")
    fs = []
    for m in re.finditer(pre + r" i=(\d+) pole=InputForm\[(.*?)\] finite=InputForm\[(.*?)\]", s):
        fs.append(cpx(m.group(3)))
    return fs


M0i = 84628029.61894839
old = read("eval_per_amp41.log", "EPA41")
xi2 = read("eval_xi2_41.log", "EXI2")
out = {}
for name, fs in [("xi1", old), ("xi2", xi2)]:
    tot = sum(fs)
    out[name] = {
        "total_GeV": [tot.real, tot.imag],
        "M1_over_M0": [tot.imag / M0i, -tot.real / M0i],
        "two_Re": 2 * tot.imag / M0i,
        "max_abs_single": max(abs(f) for f in fs),
        "sum_abs": sum(abs(f) for f in fs),
    }
out["note"] = ("The 41-diagram 1PI subset is strongly gauge dependent at xi=2 "
               "(~1e13 GeV), as expected without external-leg/operator counterterms. "
               "This is an attempt at an Rxi check, not a gauge-invariance test of the full amplitude.")
Path("scripts/xi_gauge_compare.json").write_text(json.dumps(out, ensure_ascii=False, indent=2), encoding="utf-8")
print(json.dumps(out, ensure_ascii=False, indent=1))
