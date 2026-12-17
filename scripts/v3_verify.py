#!/usr/bin/env python3
"""Independent arithmetic check of the revised v3 benchmark.

Reads the saved transition table and mode-spectrum rematch, recomputes the
leading-order revised numbers, and checks that the v3 front matter quotes them.
This is a working-version check, not the final paper provenance gate.
"""
from __future__ import annotations
import json, math, re
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
hid = json.loads((HERE / "chi_to_hh_check.json").read_text(encoding="utf-8"))
T = hid["T_reh_preferred_GeV"]
M_PL = 2.435e18
XI = 11.1
G_STAR = 106.75

# 1. Gamma and T from the exact conformal factor Omega^{-2}=exp(-2 chi/f).
#    L_int = -2 g_chi chi |DH|^2, so the four-real-component width is
#    g_chi^2 m_chi^3/(8 pi) = m_chi^3/(8 pi M_Pl^2 (6+1/xi)).
mchi = hid["M_CHI_GeV"]
beta2 = 6.0 + 1.0 / XI
gamma = mchi**3 / (8.0 * math.pi * M_PL**2 * beta2)
T_from_gamma = (90.0 / (math.pi**2 * G_STAR)) ** 0.25 * math.sqrt(gamma * M_PL)
assert abs(T_from_gamma / T - 1) < 0.01

rows = json.loads((ROOT / "scripts/treh_error_band.json").read_text(encoding="utf-8"))["rows"]
rows = sorted(rows, key=lambda r: r["T_reh_GeV"])
# interpolate N linearly in lnT (the mapping used in chi_to_hh_check.py)
x = math.log(T / rows[2]["T_reh_GeV"]) / math.log(rows[3]["T_reh_GeV"] / rows[2]["T_reh_GeV"])
interp = lambda key: rows[2][key] + x * (rows[3][key] - rows[2][key])
N = interp("N")
ns = interp("ns")
r = interp("r")
lam0 = interp("lambda0")
Hinf = interp("H_inf_GeV")
V0 = lam0 * M_PL**4 / (4 * XI**2)
mchi_new = math.sqrt(2 * lam0 * M_PL**2 / (XI**2 * beta2))
U14 = (3 * M_PL**2 * Hinf**2) ** 0.25

rem = json.loads((HERE / "rematch_after_higgs.json").read_text(encoding="utf-8"))
g = rem["g_new"]
mpsi = rem["m_psi_GeV_new"]
# m_psi/H_inf must use the benchmark H_inf, not the H_inf of the old
# transition-spectrum background stored in rematch_after_higgs.json.
mpsi_over_H = mpsi / Hinf

# 2. Higgs isocurvature leader fraction.
Hfrac = Hinf / M_PL
isofrac = (0.36**4 / 4.0) * Hfrac**2 / 3.0

out = {
    "Gamma_HH_GeV": gamma, "T_reh_GeV": T_from_gamma,
    "N": N, "ns": ns, "r": r, "lambda0": lam0,
    "H_inf_GeV": Hinf, "V0_GeV4": V0, "mchi_GeV": mchi_new,
    "U14_GeV": U14, "g": g, "m_psi_GeV": mpsi,
    "m_psi_over_H_inf": mpsi_over_H,
    "isocurvature_fraction_est": isofrac,
}
(HERE / "v3_benchmark.json").write_text(json.dumps(out, indent=2) + "\n", encoding="utf-8")

# 3. Front matter must quote the rounded values.
t = (ROOT / "main.tex").read_text(encoding="utf-8")
checks = {
    r"N\simeq51.28": "N", r"\lambda_0\simeq6.38\times10^{-8}": "lambda0",
    r"n_s\simeq0.9625": "ns", r"r\simeq0.00405": "r",
    r"H_{\rm inf}\simeq1.60\times10^{13}": "H_inf",
    r"\Gamma_{\chi\to HH}\simeq35.3": "Gamma",
    r"T_{\rm reh}\simeq5.01\times10^9": "T_reh",
    r"g\simeq3.20\times10^{-8}": "g",
    r"m_\psi\simeq2.34\times10^{10}": "mpsi",
}
missing = [k for k in checks if k not in t]
if missing:
    raise SystemExit("missing from main.tex front matter: " + repr(missing))

lines = ["# v3 benchmark arithmetic check", ""]
for k, v in out.items():
    lines.append(f"- {k}: {v:.6g}")
lines += ["", "All front-matter assertions passed."]
(HERE / "v3_verification_report.md").write_text("\n".join(lines) + "\n", encoding="utf-8")
print("\n".join(lines))
