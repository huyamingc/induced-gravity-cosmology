#!/usr/bin/env python3
"""Robustness of the v3 fixed point to a per-mille/few-percent shift in
Gamma_HH from a future one-loop calculation.  Uses only the saved N(T) map and
the light-branch scaling g propto T^{-1/2}."""
import json, math
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
chi = json.loads((ROOT / "scripts/chi_to_hh_check.json").read_text(encoding="utf-8"))
rem = json.loads((ROOT / "scripts/rematch_after_higgs.json").read_text(encoding="utf-8"))
rows = json.loads((ROOT / "scripts/treh_error_band.json").read_text(encoding="utf-8"))["rows"]
pairs = sorted((r["T_reh_GeV"], r["N"]) for r in rows)
T0 = chi["T_reh_preferred_GeV"]
N0 = chi["N_at_T_preferred"]
g0 = rem["g_new"]

def N_of_T(T):
    for (t1,n1),(t2,n2) in zip(pairs,pairs[1:]):
        if t1 <= T <= t2:
            x=math.log(T/t1)/math.log(t2/t1)
            return n1+x*(n2-n1)
    raise ValueError(T)

rowsout=[]
for eps in (-0.05,-0.01,0.0,0.01,0.05):
    T=T0*math.sqrt(1+eps)
    N=N_of_T(T)
    g=g0*(1+eps)**-0.25
    rowsout.append({"delta_Gamma_over_Gamma":eps,"N":N,"delta_N":N-N0,
                    "T_reh_GeV":T,"g":g,"delta_g_over_g":g/g0-1})
out={"baseline_N":N0,"baseline_g":g0,"scenarios":rowsout,
     "note":"linearized response only; a true O(g^2) Gamma requires the loop calculation"}
path=Path(__file__).resolve().parent/"one_loop_sensitivity.json"
path.write_text(json.dumps(out,indent=2)+"\n",encoding="utf-8")
print(json.dumps(out,indent=2))
