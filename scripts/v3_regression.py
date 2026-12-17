#!/usr/bin/env python3
"""v3 regression audit.

Type: AUDIT.
Reads the saved v3 calculation artefacts, recomputes the self-consistent
fixed point and the Higgs-channel spectrum rematch, verifies the headline
numbers in main.tex, and rejects the superseded one-pass values.

This is the lightweight regression gate for the active v3 main manuscript.
The old 152-claim gate describes the frozen v1 snapshot in archive/original_v1/.
"""
from __future__ import annotations
import json, math
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
FILES = {}
def load(name):
    p = HERE / name
    FILES[name] = p
    return json.loads(p.read_text(encoding="utf-8"))
def rel(a, b):
    return abs(a - b) / abs(b) if b else abs(a - b)

chi = load("chi_to_hh_check.json")
bench = load("v3_benchmark.json")
rem = load("rematch_after_higgs.json")
psi = load("psi_mode_oscillating.json")
rows = json.loads((HERE / "treh_error_band.json").read_text(encoding="utf-8"))["rows"]
t = (ROOT / "main.tex").read_text(encoding="utf-8")

M = chi["M_PL_reduced_GeV"]
xi = chi["xi"]
beta2 = 6.0 + 1.0 / xi
T = chi["T_reh_preferred_GeV"]
N = chi["N_at_T_preferred"]

# 1. fixed-point consistency checks
mchi = math.sqrt(2.0 * chi["lambda0"] * M**2 / (xi**2 * beta2))
assert rel(mchi, chi["M_CHI_GeV"]) < 1e-12, "mchi(lambda0) mismatch"
# Exact conformal factor Omega^{-2}=exp(-2 chi/f): the operator is
# -2 g_chi chi |DH|^2, so four real components give 1/(8 pi).
gamma = mchi**3 / (8.0 * math.pi * M**2 * beta2)
assert rel(gamma, chi["Gamma_HH_preferred_GeV"]) < 1e-12, "Gamma(mchi) mismatch"
Tcalc = (90.0 / (math.pi**2 * chi["g_star"])) ** 0.25 * math.sqrt(gamma * M)
assert rel(Tcalc, T) < 1e-12, "T(Gamma) mismatch"

pairs = sorted((r["T_reh_GeV"], r["N"]) for r in rows)
def N_for_T(Tv):
    for (t1, n1), (t2, n2) in zip(pairs, pairs[1:]):
        if t1 <= Tv <= t2:
            x = math.log(Tv / t1) / math.log(t2 / t1)
            return n1 + x * (n2 - n1)
    raise ValueError(Tv)
Ncalc = N_for_T(Tcalc)
assert abs(Ncalc - N) < 1e-10, "N(T) fixed-point residual too large"

byN = sorted((r["N"], r["lambda0"]) for r in rows)
def lam_of_N(Nv):
    for (n1, v1), (n2, v2) in zip(byN, byN[1:]):
        if n1 <= Nv <= n2:
            return v1 + (v2 - v1) * (Nv - n1) / (n2 - n1)
    raise ValueError(Nv)
assert rel(lam_of_N(N), chi["lambda0"]) < 1e-12, "lambda0(N) mismatch"

# 2. benchmark JSON agrees with the source artefacts
for k in ["Gamma_HH_GeV", "T_reh_GeV", "N", "lambda0", "g", "m_psi_GeV", "m_psi_over_H_inf"]:
    # map names used in v3_benchmark.json
    mk = {"Gamma_HH_GeV": "Gamma_HH_GeV", "T_reh_GeV": "T_reh_GeV", "N": "N",
          "lambda0": "lambda0", "g": "g", "m_psi_GeV": "m_psi_GeV",
          "m_psi_over_H_inf": "m_psi_over_H_inf"}[k]
    assert mk in bench, mk
assert rel(bench["Gamma_HH_GeV"], gamma) < 1e-12
assert rel(bench["T_reh_GeV"], T) < 1e-12
assert abs(bench["N"] - N) < 1e-10
assert rel(bench["lambda0"], chi["lambda0"]) < 1e-12
assert rel(bench["g"], rem["g_new"]) < 1e-12
assert rel(bench["m_psi_GeV"], rem["m_psi_GeV_new"]) < 1e-12
assert rel(bench["m_psi_over_H_inf"], rem["m_psi_GeV_new"] / bench["H_inf_GeV"]) < 1e-12

# 3. abundance-rematch residual against the saved mode spectrum
scan = psi["scan"]
ms = sorted(float(k) for k in scan)
lnm = [math.log(x) for x in ms]
lnn = [math.log(scan[f"{x:g}"]["exact"]) for x in ms]
def n_at(mv):
    x = math.log(mv)
    for i in range(len(ms)-1):
        if lnm[i] <= x <= lnm[i+1]:
            f = (x - lnm[i]) / (lnm[i+1] - lnm[i])
            return math.exp(lnn[i] + f * (lnn[i+1] - lnn[i]))
    raise ValueError(mv)
F = (rem["m_over_Hinf_new"] * n_at(rem["m_over_Hinf_new"])
     / (rem["m0_over_Hinf"] * rem["n0_over_H3"])
     - rem["T_old_GeV"] / rem["T_new_GeV"])
assert abs(F) < 1e-10, f"rematch residual {F}"
H = psi["constants"]["H_inf_GeV"]
PhiV = psi["constants"]["Phi_V_GeV"]
assert rel(rem["g_new"], rem["m_over_Hinf_new"] * H / PhiV) < 1e-12
assert rel(rem["m_psi_GeV_new"], rem["m_over_Hinf_new"] * H) < 1e-12

# 4. manuscript: new values present, superseded one-pass values absent
need = [
    r"N\simeq51.28", r"\Gamma_{\chi\to HH}\simeq35.3",
    r"T_{\rm reh}\simeq5.01\times10^9", r"g\simeq3.20\times10^{-8}",
    r"m_\psi\simeq2.34\times10^{10}", r"51.28 & $6.38\times10^{-8}$",
]
for s in need:
    assert s in t, "missing from main.tex: " + s
for s in ["37.8", "5.19", "51.29", r"3.15\times10^{-8}", r"2.30\times10^{10}",
          "51.05", r"\Gamma_{\chi\to HH}\simeq8.94", r"T_{\rm reh}\simeq2.52\times10^9",
          r"g\simeq4.49\times10^{-8}", r"m_\psi\simeq3.28\times10^{10}",
          r"6.44\times10^{-8}", "0.9624"]:
    assert s not in t, "superseded wrong-32pi/one-pass value remains in main.tex: " + s

report = {
    "fixed_point_residual_N": abs(Ncalc - N),
    "T_reh_GeV": Tcalc,
    "Gamma_GeV": gamma,
    "rematch_residual_F": F,
    "g_new": rem["g_new"],
    "m_psi_GeV_new": rem["m_psi_GeV_new"],
    "checks_passed": True,
}
(HERE / "v3_regression_report.md").write_text(
    "# v3 regression audit\n\n"
    + "\n".join(f"- {k}: {v}" for k, v in report.items()) + "\n",
    encoding="utf-8")
print(json.dumps(report, indent=2))
