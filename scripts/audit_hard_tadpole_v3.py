#!/usr/bin/env python3
"""Arithmetic recheck of the hard-tadpole / Ricci-displacement numbers (AUDIT).

Uses the v3 benchmark inputs and the formulas printed in Sec. VI and App. D5.
This is an independent numerical check of the quoted estimates at the
reference scale mu = m_psi, not a new QFT calculation.  The one-loop tadpole
coefficient carries a ln(m_psi^2/mu^2) term; phi_min is scheme-dependent and
is not a renormalisation-invariant prediction.
"""
from __future__ import annotations

import json
import math
from pathlib import Path

HERE = Path(__file__).resolve().parent
b = json.loads((HERE / "v3_benchmark.json").read_text(encoding="utf-8"))
chi = json.loads((HERE / "chi_to_hh_check.json").read_text(encoding="utf-8"))
xi = float(chi["xi"])
MP = float(chi["M_PL_reduced_GeV"])
H0 = 1.4377e-42
OmegaL = 0.683
lam = float(chi["lambda0"])
mchi = float(chi["M_CHI_GeV"])
mpsi = float(b["m_psi_GeV"])

mp = math.sqrt(2.0 * lam) * (MP / math.sqrt(xi))
frame_factor = (6.0 * xi + 1.0) ** 2
c = mpsi ** 4 / (8.0 * math.pi ** 2)
phi = c / (mchi ** 2 * MP ** 2 * (6.0 + 1.0 / xi))
delta_alpha = 2.0 * phi
dw_over_w = (lam / xi ** 2) * phi ** 2

R0 = 9.2 * H0 ** 2
delta_phi_ratio = xi ** 2 * R0 / (2.0 * lam * MP ** 2)
delta_A_over_A = 2.0 * delta_phi_ratio
dw_ricci = delta_phi_ratio ** 2 / (6.0 * OmegaL * xi)

out = {
    "inputs": {"xi": xi, "m_chi_GeV": mchi, "m_psi_GeV": mpsi,
               "lambda0": lam, "M_Pl_reduced_GeV": MP, "H0_GeV": H0},
    "reference_scale_mu": "m_psi",
    "scale_note": "c(mu) contains ln(m_psi^2/mu^2); phi_min is a scheme-dependent estimate at mu=m_psi, not a renormalisation-invariant prediction.",
    "m_phi_GeV": mp,
    "frame_factor": frame_factor,
    "c_GeV4": c,
    "phi_min": phi,
    "two_phi_min": delta_alpha,
    "dw_over_w": dw_over_w,
    "Ricci_delta_phi_over_PhiV": delta_phi_ratio,
    "Ricci_deltaA_over_A": delta_A_over_A,
    "Ricci_dw": dw_ricci,
    "phi_over_Ricci": phi / delta_phi_ratio,
    "log10_phi_over_Ricci": math.log10(phi / delta_phi_ratio),
}
(HERE / "hard_tadpole_v3.json").write_text(
    json.dumps(out, indent=2) + "\n", encoding="utf-8")
for name, value in out.items():
    if isinstance(value, (dict, str)):
        continue
    print(f"{name}: {value:.6e}")
