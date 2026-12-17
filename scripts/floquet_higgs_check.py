#!/usr/bin/env python3
"""Preliminary Floquet scan for Higgs perturbations driven by the derivative
kinetic coupling e^{-2 phi}|D h|^2.

Approximation: Minkowski time, harmonic phi(t)=A cos(m_chi t),
A = x_turn/2 = 0.4395 (the turning-point amplitude at the end of inflation),
with tau = m_chi t.  For h = e^{phi} u:
    u'' + [kappa^2 - A cos(tau) - A^2/2 (1-cos 2 tau)] u = 0,
    kappa = k/(a m_chi).
This is a diagnostic, not a final preheating calculation (expansion, anharmonic
background, backreaction omitted).
"""
from __future__ import annotations
import json
import numpy as np
from scipy.integrate import solve_ivp
from pathlib import Path

A = 0.4395
T = 2.0 * np.pi
kappas = [0.0, 0.05, 0.1, 0.2, 0.3, 0.4, 0.5, 0.7, 1.0, 1.5]
rows = []
for kappa in kappas:
    def rhs(t, y):
        q = kappa**2 - A*np.cos(t) - 0.5*A*A*(1.0 - np.cos(2.0*t))
        return np.array([y[1], -q*y[0]])
    M = np.zeros((2, 2))
    for j in range(2):
        y0 = np.zeros(2); y0[j] = 1.0
        sol = solve_ivp(rhs, [0.0, T], y0, rtol=1e-10, atol=1e-12,
                        method="DOP853")
        M[:, j] = sol.y[:, -1]
    ev = np.linalg.eigvals(M)
    mu = np.log(np.max(np.abs(ev))).real / T
    rows.append({"kappa": kappa, "max_abs_eig": float(np.max(np.abs(ev))),
                 "mu_per_mchi": float(mu)})
out = Path(__file__).resolve().parent / "floquet_higgs_check.json"
out.write_text(json.dumps({"A_phi": A, "rows": rows}, indent=2) + "\n",
               encoding="utf-8")
for r in rows:
    print(f"kappa={r['kappa']:.2f}  |eig|max={r['max_abs_eig']:.6g}  "
          f"mu/mchi={r['mu_per_mchi']:.4g}")
