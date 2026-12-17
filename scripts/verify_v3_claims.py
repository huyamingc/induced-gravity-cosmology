#!/usr/bin/env python3
"""v3 claims registry and recomputation audit (AUDIT).

The frozen-v1 archive/original_v1/main.tex claim table (verify_numerics.py)
is intentionally left untouched.  This file covers the v3 self-consistent
benchmark now in main.tex: every headline quantity, plus its derived companions.
The paper values below are the rounded strings in main.tex; the computed
values come from the v3 JSON artefacts.
"""
from __future__ import annotations
import json, math
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
chi = json.loads((HERE / "chi_to_hh_check.json").read_text(encoding="utf-8"))
rem = json.loads((HERE / "rematch_after_higgs.json").read_text(encoding="utf-8"))
bench = json.loads((HERE / "v3_benchmark.json").read_text(encoding="utf-8"))
psi = json.loads((HERE / "psi_mode_oscillating.json").read_text(encoding="utf-8"))

rows = json.loads((HERE / "treh_error_band.json").read_text(encoding="utf-8"))["rows"]
def interp_T(T, key):
    pairs = sorted((r["T_reh_GeV"], r[key]) for r in rows)
    for (t1, v1), (t2, v2) in zip(pairs, pairs[1:]):
        if t1 <= T <= t2:
            x = math.log(T / t1) / math.log(t2 / t1)
            return v1 + x * (v2 - v1)
    raise ValueError(T)
T = chi["T_reh_preferred_GeV"]
N = chi["N_at_T_preferred"]
ns = interp_T(T, "ns")
r = interp_T(T, "r")
lam = interp_T(T, "lambda0")
H = interp_T(T, "H_inf_GeV")
# derived quantities from the action normalisation in chi_to_hh_check
V0 = lam * (chi["M_PL_reduced_GeV"] ** 4) / (4 * chi["xi"] ** 2)
mchi = chi["M_CHI_GeV"]
U14 = (3 * chi["M_PL_reduced_GeV"] ** 2 * H ** 2) ** 0.25
# The benchmark H_inf is evaluated at N=51.28, so divide m_psi by that H_inf.
mpsi_over_H = rem["m_psi_GeV_new"] / H
iso = bench["isocurvature_fraction_est"]

claims = [
    ("N", 51.28, N, 1e-4, "abstract / Table 1 / Conclusions"),
    ("lambda0", 6.38e-8, lam, 3e-3, "abstract / Table 1"),
    ("n_s", 0.9625, ns, 1e-4, "abstract / Table 1"),
    ("r", 0.00405, r, 2e-3, "abstract / Table 1"),
    ("H_inf [GeV]", 1.60e13, H, 3e-3, "abstract / Table 1"),
    ("Gamma_HH [GeV]", 35.3, chi["Gamma_HH_preferred_GeV"], 1e-3, "abstract / Sec. IV"),
    ("T_reh [GeV]", 5.01e9, T, 1e-3, "abstract / Table 1"),
    ("g", 3.20e-8, rem["g_new"], 3e-3, "abstract / Sec. V"),
    ("m_psi [GeV]", 2.34e10, rem["m_psi_GeV_new"], 2e-3, "abstract / Conclusions"),
    ("m_psi/H_inf", 1.46e-3, mpsi_over_H, 4e-3, "Sec. V"),
    ("m_chi [GeV]", 3.176e13, mchi, 5e-4, "derived"),
    ("V0 [GeV^4]", 4.552e63, V0, 1e-4, "derived"),
    ("U1/4 [GeV]", 8.214e15, U14, 1e-4, "derived"),
    ("isocurvature fraction", 6.04e-14, iso, 2e-2, "Sec. V (order estimate)"),
]

failed = 0
lines = ["# v3 claims registry\n", "| quantity | paper | computed | rel.err | tol | status | where |", "|---|---:|---:|---:|---:|---|---|"]
for name, paper, comp, tol, where in claims:
    err = abs(paper - comp) / abs(comp) if comp else abs(paper)
    ok = err <= tol
    failed += 0 if ok else 1
    lines.append(f"| {name} | {paper:.6g} | {comp:.6g} | {err:.2e} | {tol:.1e} | {'OK' if ok else 'FAIL'} | {where} |")

report = {
    "claims": len(claims), "failures": failed,
    "fixed_point": {"N": N, "T_reh_GeV": T, "Gamma_GeV": chi["Gamma_HH_preferred_GeV"]},
    "rematch": {"g": rem["g_new"], "m_psi_GeV": rem["m_psi_GeV_new"]},
}
(HERE / "v3_claims_report.json").write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
(HERE / "v3_claims_report.md").write_text("\n".join(lines) + "\n", encoding="utf-8")
print("\n".join(lines))
print(f"\n{len(claims)} claims, {failed} failures")
if failed:
    raise SystemExit(1)
