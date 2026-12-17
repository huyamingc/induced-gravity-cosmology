#!/usr/bin/env python3
"""Re-match Omega_psi=0.265 at the new T_reh from the derivative-Higgs channel.

Uses the saved exact homogeneous-background spectrum in
scripts/psi_mode_oscillating.json and the scaling Omega_psi ∝ m n(m) T_reh
(cosmo_model.dilution is linear in T_reh at fixed g_*).  This is a
re-matching of the existing mode-equation data, not a new mode integration.
"""
import json
import math
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
import sys
sys.path.insert(0, str(ROOT / "scripts"))
import cosmo_model as cm

d = json.loads((ROOT / "scripts/psi_mode_oscillating.json").read_text(encoding="utf-8"))
scan = d["scan"]
chi = json.loads((ROOT / "scripts" / "chi_to_hh_check.json").read_text(encoding="utf-8"))
T_old = 2.1e8
T_new = chi["T_reh_preferred_GeV"]   # self-consistent fixed point from chi_to_hh_check.py
m0 = d["matching"]["exact"]["m_over_Hinf"]
n0 = d["matching"]["exact"]["n_over_H3"]
H = d["constants"]["H_inf_GeV"]
PhiV = d["constants"]["Phi_V_GeV"]

ms = sorted(float(k) for k in scan)
ns = [scan[f"{m:g}"]["exact"] for m in ms]
lnm = [math.log(x) for x in ms]
lnn = [math.log(x) for x in ns]


def n_at(m):
    x = math.log(m)
    for i in range(len(ms) - 1):
        if lnm[i] <= x <= lnm[i + 1]:
            f = (x - lnm[i]) / (lnm[i + 1] - lnm[i])
            return math.exp(lnn[i] + f * (lnn[i + 1] - lnn[i]))
    raise ValueError(m)


def F(m):
    return m * n_at(m) / (m0 * n0) - T_old / T_new


lo, hi = ms[0], ms[-1]
# Scan is log-spaced enough; bisection on monotone light branch near 0.0013-0.003.
if F(lo) * F(hi) > 0:
    raise SystemExit("no bracket")
for _ in range(200):
    mid = math.sqrt(lo * hi)
    if F(lo) * F(mid) <= 0:
        hi = mid
    else:
        lo = mid
m_star = math.sqrt(lo * hi)
n_star = n_at(m_star)
band = json.loads((ROOT / "scripts/treh_error_band_v3.json").read_text(encoding="utf-8"))
anchor = next(r for r in band["rows"] if abs(r["T_reh_GeV"] - T_new) < 1e-6 * T_new)
N_bench = anchor["N"]
H_bench = anchor["H_inf_GeV"]

out = {
    "T_old_GeV": T_old, "T_new_GeV": T_new, "m0_over_Hinf": m0,
    "n0_over_H3": n0,
    "m_over_Hinf_new": m_star,
    "n_over_H3_new": n_star,
    "n_over_H3_note": "n_over_H3_new uses the saved-spectrum background H=1.6388e13 GeV.",
    "N_benchmark": N_bench,
    "H_inf_benchmark_GeV": H_bench,
    "n_over_H3_at_benchmark_H": n_star * (H / H_bench) ** 3,
    "dilution_at_Tnew": cm.dilution(T_new),
    "dilution_at_Tnew_Nbench": cm.dilution(T_new, N_bench, chi["xi"]),
    "normalization_note": "g_new uses the saved-spectrum matching (H=1.6388e13 GeV and the N=50 end-density reference of cosmo_model.dilution). Evaluating the dilution at N=51.28 instead raises Omega by about 5% and would lower the matched g by about 2.3%; this is the open fresh-background systematic.",
    "g_new": m_star * H / PhiV,
    "m_psi_GeV_new": m_star * H,
    "m_over_Hinf_note": "m_over_Hinf_new uses the spectrum background H_inf (1.6388e13 GeV); the benchmark m_psi/H_inf at N=51.28 (H_inf=1.60e13 GeV) is computed in v3_verify.py.",
    "residual_F": F(m_star),
}
(Path(__file__).resolve().parent / "rematch_after_higgs.json").write_text(
    json.dumps(out, indent=2) + "\n", encoding="utf-8"
)
print(json.dumps(out, indent=2))
