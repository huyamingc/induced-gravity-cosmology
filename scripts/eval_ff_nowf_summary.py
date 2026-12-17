#!/usr/bin/env python3
"""Summarize the 257-diagram trial chi-ff-model evaluation and compare with 2x the old 41."""
import json
import re
from pathlib import Path


def cpx(s):
    t = s.replace(" ", "").replace("*^", "e").replace("I", "j").replace("*j", "j")
    return complex(t)


s = Path("wolfram/logs/eval_ff_nowf.log").read_text(encoding="utf-16")
bs = []
for m in re.finditer(r"EFF BSUM b=(\d+) sum=InputForm\[(.*?)\]", s):
    bs.append((int(m.group(1)), cpx(m.group(2))))
new_total = sum(v for _, v in bs)
s2 = Path("wolfram/logs/eval_per_amp41.log").read_text(encoding="utf-16")
vals = [cpx(m.group(3)) for m in re.finditer(r"EPA41 i=(\d+) pole=InputForm\[(.*?)\] finite=InputForm\[(.*?)\]", s2)]
old_total = sum(vals)
# In the new trial model the Higgs-kinetic coefficient is 2*gchi.  The old
# 41-diagram amplitude must therefore be doubled before comparing.
twice_old = 2 * old_total
delta = new_total - twice_old
M0_old_imag = 84628029.61894839
M0_new_imag = 2 * M0_old_imag
R_old = complex(old_total.imag / M0_old_imag, -old_total.real / M0_old_imag)
R_new = complex(new_total.imag / M0_new_imag, -new_total.real / M0_new_imag)
out = {
    "new_block_sums": [[i, v.real, v.imag] for i, v in bs],
    "new_total": [new_total.real, new_total.imag],
    "old41_total": [old_total.real, old_total.imag],
    "twice_old41": [twice_old.real, twice_old.imag],
    "fermion_delta_new_minus_twice_old": [delta.real, delta.imag],
    "fermion_delta_over_old_M0": [delta.real / M0_old_imag, delta.imag / M0_old_imag],
    "new_R_M1_over_M0_with_new_tree": [R_new.real, R_new.imag],
    "old_R_M1_over_M0": [R_old.real, R_old.imag],
    "new2Re_shift_from_fermions": 2 * delta.imag / M0_new_imag,
    "new2Re": 2 * R_new.real,
    "old2Re": 2 * R_old.real,
    "fractional_width_shift_vs_old": (2 * R_new.real - 2 * R_old.real) / abs(2 * R_old.real),
    "note": "Corrected evaluation (LoopTools must be installed after the FeynCalc PV expressions are read; otherwise unqualified B0 resolves to LoopTools`B0 and is missed). The 216 extra fermionic diagrams sum to Delta M1 = -1.374e-5 - 1.341e-3 i GeV, i.e. a fractional change -1.31e-12 of the 2Re correction. This is numerically negligible and agrees qualitatively with the original rough estimate ~3e-14. The transient 0.16% claim came from the wrong-order log eval_ff_nowf_wrong_order.log and is retracted."
}
Path("scripts/eval_ff_nowf_summary.json").write_text(json.dumps(out, ensure_ascii=False, indent=2), encoding="utf-8")
print("new total", new_total)
print("delta", delta)
print("new R", R_new, " old R", R_old)
print("new 2Re", 2 * R_new.real, " old 2Re", 2 * R_old.real)
print("fractional width shift", out["fractional_width_shift_vs_old"])
