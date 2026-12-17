#!/usr/bin/env python3
"""Independent tree-level amplitude/width normalisation check for chi -> H H.

From Omega^{-2}|D H|^2 = e^{-2 phi} |D H|^2 with phi=chi/(M_P sqrt(6+1/xi)),
the linear-in-chi interaction is -g chi |D H|^2 with
g=1/(M_P sqrt(6+1/xi)).  For one real component h_a this is
-(g/2) chi (d h_a)^2.  The FeynRules/FeynArts vertex i*g*p_i.p_j includes
the two identical Wick contractions; on-shell it is i*g*(m_chi^2-2m_h^2)/2.
With the 1/2 identical-particle phase-space factor, four real components
(h,G0,G1,G2) give g^2 m_chi^3/(32 pi), not the factor-four larger 8 pi
formula used in the first v3 draft.  This is a normalisation check, not an
O(g^2) result.
"""
import json, math
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
chi = json.loads((ROOT / "scripts/chi_to_hh_check.json").read_text(encoding="utf-8"))
M = chi["M_PL_reduced_GeV"]
xi = chi["xi"]
m = chi["M_CHI_GeV"]
g = 1.0 / (M * math.sqrt(6.0 + 1.0 / xi))
amp = g * (m**2 - 2.0 * 125.0**2) / 2.0
# one real species: amplitude / 2 from the identical-field contraction;
# identical-particle phase space gives |M|^2/(32 pi m).
gamma = 4.0 * amp**2 / (32.0 * math.pi * m)
assert abs(gamma/chi["Gamma_HH_preferred_GeV"] - 1.0) < 1e-12
out = {"g_dimensionless": g, "amplitude_one_channel_GeV2": amp,
       "amplitude_note": "FeynRules vertex g*p1.p2; no extra factor two for identical legs",
       "Gamma_sum4_GeV": gamma, "Gamma_json": chi["Gamma_HH_preferred_GeV"],
       "relative_difference": gamma/chi["Gamma_HH_preferred_GeV"]-1.0}
p = Path(__file__).resolve().parent / "chi_to_hh_amplitude_check.json"
p.write_text(json.dumps(out, indent=2) + "\n", encoding="utf-8")
print(json.dumps(out, indent=2))
