#!/usr/bin/env python3
"""Regression audit for derived prose numbers and stale active-manuscript claims.

Type: AUDIT
Reads:  main.tex, README.md, wolfram/README.md, saved v3 artefacts
Writes: scripts/v3_prose_audit_report.md

The 14-entry v3 claims registry covers the headline.  This audit covers the
derived numbers that were missed there and had survived from the old T_reh
benchmarks: dilution, post-decay H_reh/GW scale, endpoint energies, the n_s
window, the anomaly-channel N shift, residual displacement, and the
Tremaine--Gunn estimate.  It also rejects the stale README dark-matter section
and the claim that run_all.py is the active v3 entry point.
"""
from __future__ import annotations

import json
import math
from pathlib import Path

from scipy.optimize import brentq

ROOT = Path(__file__).resolve().parents[1]
HERE = Path(__file__).resolve().parent

import cosmo_model as cm
import lock_n_convention as lk

T = json.loads((HERE / "chi_to_hh_check.json").read_text(encoding="utf-8"))["T_reh_preferred_GeV"]
rem = json.loads((HERE / "rematch_after_higgs.json").read_text(encoding="utf-8"))
psi = json.loads((HERE / "psi_mode_oscillating.json").read_text(encoding="utf-8"))
tex = (ROOT / "main.tex").read_text(encoding="utf-8")
readme = (ROOT / "README.md").read_text(encoding="utf-8")
wreadme = (ROOT / "wolfram" / "README.md").read_text(encoding="utf-8")
XI = 11.1
N = rem["N_benchmark"]
p = lk.point(XI, N)
M = cm.M_P
rho_end = cm.rho_end(N, XI)
dil_saved = cm.dilution(T)
dil_scaled = cm.dilution(T, N, XI)
rho_residual = rho_end * dil_scaled
H_reh = math.sqrt(math.pi**2 * 106.75 / 90.0) * T**2 / M
Omega_GW = 1e-5 * (H_reh / M) ** 2
mpsi = rem["m_psi_GeV_new"]
Q = mpsi**4
N_low = brentq(lambda n: lk.point(XI, n)["ns"] - 0.9565, 30, 80)
N_high = brentq(lambda n: lk.point(XI, n)["ns"] - 0.9733, 30, 120)
N_1sig_low = brentq(lambda n: lk.point(XI, n)["ns"] - 0.9607, 30, 80)
N_anom = lk.N_derived_for_T(p, 2.1e8)
dN_anom = N - N_anom

checks = []


def check(name, ok, detail):
    checks.append((name, bool(ok), detail))


def forbidden(label, patterns, text=tex):
    hits = [x for x in patterns if x in text]
    check(label, not hits, "absent" if not hits else "REMAINS: " + repr(hits))


# Independent numerical expectations.
check("dilution(T_reh=5.011e9, saved normalization)", abs(dil_saved / 5.11e-92 - 1) < 3e-3, f"{dil_saved:.6e}")
check("dilution at N=51.28 end density", abs(dil_scaled / 5.37e-92 - 1) < 3e-3, f"{dil_scaled:.6e}")
check("residual condensate density", abs(rho_residual / 8.36e-29 - 1) < 5e-3, f"{rho_residual:.6e} GeV^4")
check("H_reh at benchmark", abs(H_reh / 35.3 - 1) < 2e-3, f"{H_reh:.4f} GeV")
check("preheating GW scale", abs(Omega_GW / 2.1e-39 - 1) < 2e-2, f"{Omega_GW:.4e}")
check("V_end at benchmark", abs(p["V_end"] / 1.30e63 - 1) < 8e-3, f"{p['V_end']:.6e}")
check("K_end at benchmark", abs(p["V_end"] * cm.K_over_V_end() / 2.6e62 - 1) < 8e-3,
      f"{p['V_end'] * cm.K_over_V_end():.6e}")
check("Tremaine-Gunn Q~m_psi^4", abs(Q / 3.0e41 - 1) < 2e-2, f"{Q:.5e}")
check("appendix references use the semantic label",
      r"\label{app:D}" in tex and r"\ref{app:D}0" in tex
      and all(x not in tex for x in [r"Appendix~D", r"App.~D"]),
      "D, D0, D4, D5, D5c resolve through \\ref{app:D}+suffix")
check("n_s-only 2sigma lower edge", abs(N_low - 44.0) < 0.1, f"N={N_low:.3f}")
check("n_s-only 2sigma upper edge", abs(N_high - 72.6) < 0.2, f"N={N_high:.3f}")
check("n_s 1sigma lower edge", abs(N_1sig_low - 48.85) < 0.15, f"N={N_1sig_low:.3f}")
check("anomaly-channel Delta N", abs(dN_anom - 1.06) < 0.02, f"{dN_anom:.4f}")
check("n_psi at benchmark H", abs(rem["n_over_H3_at_benchmark_H"] / 1.99e-6 - 1) < 5e-3,
      f"{rem['n_over_H3_at_benchmark_H']:.6e}")
rho_psi = rem["m_psi_GeV_new"] * rem["n_over_H3_new"] * psi["constants"]["H_inf_GeV"] ** 3
ratio_psi_end = rho_psi / rho_end
check("rho_psi at production", abs(rho_psi / 1.91e44 - 1) < 5e-3, f"{rho_psi:.5e} GeV^4")
check("rho_psi/rho_end and reheating ratio", abs(ratio_psi_end / 1.22e-19 - 1) < 5e-3,
      f"{ratio_psi_end:.5e}")
rho_cond_over_DM = rho_residual / 9.7e-48
check("stable-condensate overclosure relative to DM", abs(rho_cond_over_DM / 8.6e18 - 1) < 0.02,
      f"{rho_cond_over_DM:.3e}")
lambda_self = p["lambda0"] * cm.beta_p(XI) ** 4 / (4.0 * XI ** 2)
check("scalar self-coupling estimate", abs(lambda_self / 5.6e-11 - 1) < 0.01, f"{lambda_self:.4e}")
alpha_s = 0.0262
gamma_gg = 7.0 ** 2 * alpha_s ** 2 * p["m_chi"] ** 3 / (
    16.0 * math.pi ** 3 * M ** 2 * (6.0 + 1.0 / XI))
check("QCD anomaly width at printed inputs", abs(gamma_gg / 0.060 - 1) < 0.01, f"{gamma_gg:.4f} GeV")
T_gg = (90.0 / (math.pi ** 2 * 106.75)) ** 0.25 * math.sqrt(gamma_gg * M) / 1.0
check("QCD-only anomaly temperature", abs(T_gg / 2.1e8 - 1) < 0.03, f"{T_gg:.3e} GeV")
check("graviton-loop rate scale arithmetic",
      abs(p["m_chi"] ** 5 / (16.0 * math.pi ** 2 * M ** 4) / 5.8e-9 - 1) < 0.01,
      f"{p['m_chi'] ** 5 / (16.0 * math.pi ** 2 * M ** 4):.3e} GeV")

# Printed rounding in main.tex.
needed_tex = [
    r"m_\psi\simeq1.46\times10^{-3}H_{\rm inf}",
    r"5.11\times10^{-92}", r"5.37\times10^{-92}", r"1.99\times10^{-6}",
    r"8.36\times10^{-29}", r"2.1\times10^{-39}", r"35.3", r"2.6\times10^{62}",
    r"1.30\times10^{63}", r"3.0\times10^{41}", r"\Delta N\simeq1.06",
    r"N\approx44", r"N\approx44.0", r"55.6", r"3.02N",
    r"\mathcal{G}\mathcal{G}", r"v3\_regression.py", r"audit\_v3\_prose.py",
    r"c(\mu)\,\varphi", r"\mu=m_\psi", r"5.8\times10^{-9}",
    r"5.6\times10^{-11}", r"\Gamma_{\chi\to gg}\simeq0.060",
    r"below $10^{-59}$", r"does not exclude a resonant band",
    r"not a structural distinction from $R^2$ inflation",
    r"scheme-dependent estimate", r"does not establish that non-homogeneous",
    r"1.91\times10^{44}", r"1.22\times10^{-19}",
    r"by $\sim10^{19}$ relative to the dark-matter budget",
]
for s in needed_tex:
    check("main.tex has " + s, s in tex, "present" if s in tex else "MISSING")
forbidden("main.tex stale numeric/window/entry-point strings", [
    r"1.02\times10^{-92}", r"1.65\times10^{-29}", r"1.36\times10^{63}",
    r"2.7\times10^{62}", r"4.8\times10^{-23}", r"1.4\times10^{44}",
    r"6.6\times10^{-3}", r"\Delta N\lesssim0.5", r"e^{3.05N}",
    r"45$--$56", r"45\text{--}56", r"\chi\to h\bar h",
    r"anomaly-driven radiation bath", r"single entry point, \texttt{scripts/run\_all.py}",
    r"making the conformal-anomaly decay the dominant reheating channel",
    r"structurally closed", r"in contrast to $R^2$ inflation",
    r"independent of the renormalisation scale", r"4\times10^{-11}",
    r"10^{-8}\,$GeV", r"\Gamma_{\chi\to gg}\simeq0.065",
    r"removes the initial reason for alarm", r"strictly zero",
    r"vanishes for every", r"\Delta w\leq10^{-10}",
    r"1.8\times10^{44}", r"1.1\times10^{-19}",
    r"by $\sim10^{18}$ relative to the dark-matter budget",
])
check("45--56 absent from README active text", "45--56" not in readme and "45–56" not in readme, "absent")
check("old README dark-matter numbers removed",
      all(x not in readme for x in ["g ~ 1.5e-7", "m_psi ~ 1.1e11", "g = 1.0e-7", "m_psi = 7.5e10", "multiplier 1.48"]),
      "old DM section absent")
check("README carries active benchmark g and m_psi",
      r"g\simeq3.20\times10^{-8}" in readme or "g=3.2045" in readme or "3.2045" in readme, "active values present")
check("README active entry point is not run_all",
      "run_all.py is the single entry point" not in readme, "legacy wording absent")
check("README mentions new prose gate", "audit_v3_prose.py" in readme, "present" if "audit_v3_prose.py" in readme else "MISSING")
check("README mentions requirements.txt", "requirements.txt" in readme, "present" if "requirements.txt" in readme else "MISSING")
check("wolfram README warns about old one-loop normalization",
      any(s in wreadme for s in ["旧归一化", "旧 gchi", "仅可用于比值", "ratio-only", "old normalization"]),
      "caution present")

failed = [c for c in checks if not c[1]]
lines = ["# v3 prose consistency audit", "", "| check | result | detail |", "|---|---|---|"]
for name, ok, detail in checks:
    lines.append(f"| {name} | {'PASS' if ok else 'FAIL'} | {detail} |")
lines += ["", f"{len(checks)} checks, {len(failed)} failures", ""]
report = "\n".join(lines)
(HERE / "v3_prose_audit_report.md").write_text(report, encoding="utf-8")
print(report)
if failed:
    raise SystemExit(1)
