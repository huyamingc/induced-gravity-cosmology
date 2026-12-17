#!/usr/bin/env python3
"""Self-consistent leading-order derivative-Higgs channel chi -> HH.

Uses the exact Einstein-frame kinetic term (Eq. eq:LkinH)

    L_kin = 1/2 (d chi)^2 + Omega^{-2} |D H|^2,
    phi = ln(Phi/PhiV), Omega = e^phi, d chi/d phi = M_P sqrt(6+1/xi).

Writing f = M_P sqrt(6+1/xi) and phi = chi/f gives

    Omega^{-2} = e^{-2 phi} = 1 - 2 chi/f + O(chi^2),

so the linear interaction is -2 g_chi chi |D H|^2 with g_chi = 1/f
(not -g_chi chi |D H|^2).  For one real component h the interaction is
-g_chi chi (d h)^2, the vertex is 2 i g_chi p1.p2 and the on-shell
amplitude is g_chi (m_chi^2 - 2 m_h^2) (twice the 32-pi version).
With the 1/2 identical-particle phase-space factor the single channel
width is g_chi^2 m_chi^3/(32 pi); four real doublet components give

    Gamma_{chi -> HH} = g_chi^2 m_chi^3/(8 pi)
                      = m_chi^3 / [8 pi M_Pl^2 (6 + 1/xi)] .

The earlier v3 expression with 32 pi (8.935 GeV) is 4 times too small:
it assumed L_int = -g_chi chi |DH|^2, dropping the factor 2 in
Omega^{-2}=exp(-2 chi/f).  The FeynRules/FeynArts checks only verified
the model for gchi=1/f, not the coefficient of the conformal factor.

Because m_chi^2 = 2 lambda_0 / [xi^2 (6+1/xi)] M_Pl^2 and lambda_0
depends on N, the temperature map

    T_reh = (90/(pi^2 g_*))^(1/4) sqrt(Gamma M_Pl),   N = N(T_reh)

must be iterated to a fixed point.

Inputs:  scripts/treh_error_band.json (N <-> T map and lambda_0(N)).
Output:  scripts/chi_to_hh_check.json.
Type:    COMPUTE / check (leading-order, no thermal or NLO corrections).
"""
import json
import math
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
XI = 11.1
M_PL = 2.435e18
G_STAR = 106.75
BETA_O2 = 6.0 + 1.0 / XI
PREF = (90.0 / (math.pi**2 * G_STAR)) ** 0.25

rows = json.loads((ROOT / "scripts" / "treh_error_band.json").read_text(encoding="utf-8"))["rows"]
pairs = sorted((r["T_reh_GeV"], r["N"]) for r in rows)
byN = sorted((r["N"], r["lambda0"]) for r in rows)


def N_for_T(T):
    if T <= pairs[0][0]:
        return pairs[0][1]
    if T >= pairs[-1][0]:
        (t1, n1), (t2, n2) = pairs[-2], pairs[-1]
        return n2 + (n2 - n1) * math.log(T / t2) / math.log(t2 / t1)
    for (t1, n1), (t2, n2) in zip(pairs, pairs[1:]):
        if t1 <= T <= t2:
            x = math.log(T / t1) / math.log(t2 / t1)
            return n1 + x * (n2 - n1)
    raise ValueError(T)


def lam_of_N(N):
    for (n1, v1), (n2, v2) in zip(byN, byN[1:]):
        if n1 <= N <= n2:
            return v1 + (v2 - v1) * (N - n1) / (n2 - n1)
    raise ValueError(N)


def mchi_of_N(N):
    lam = lam_of_N(N)
    return math.sqrt(2.0 * lam * M_PL**2 / (XI**2 * BETA_O2))


def gamma_of_mchi(mchi):
    # L_int = -2 g_chi chi |DH|^2 -> Gamma = g_chi^2 m_chi^3/(8 pi)
    return mchi**3 / (8.0 * math.pi * M_PL**2 * BETA_O2)


def T_of_gamma(gamma):
    return PREF * math.sqrt(gamma * M_PL)


# Fixed-point iteration N -> lambda_0 -> m_chi -> Gamma -> T -> N(T).
N = 51.29
hist = []
for i in range(50):
    mchi = mchi_of_N(N)
    gamma = gamma_of_mchi(mchi)
    T = T_of_gamma(gamma)
    Nnew = N_for_T(T)
    hist.append((N, mchi, gamma, T, Nnew))
    if abs(Nnew - N) < 1e-12:
        break
    N = Nnew
else:
    raise SystemExit("fixed-point iteration did not converge")

N = Nnew
lam = lam_of_N(N)
mchi = mchi_of_N(N)
gamma = gamma_of_mchi(mchi)
T = T_of_gamma(gamma)
out = {
    "xi": XI,
    "M_PL_reduced_GeV": M_PL,
    "g_star": G_STAR,
    "M_CHI_GeV": mchi,
    "lambda0": lam,
    "Gamma_HH_preferred_GeV": gamma,
    "T_reh_preferred_GeV": T,
    "N_at_T_preferred": N,
    "fixed_point_iterations": i,
    "note": "tree-level four-real-component width g_chi^2 m_chi^3/(8 pi) from Omega^{-2}=exp(-2 chi/f); solved self-consistently with lambda0(N)",
    "superseded_wrong_32pi_point": {
        "Gamma_HH_GeV": 8.935339833961205,
        "T_reh_GeV": 2521730900.0826063,
        "N": 51.050420523798216,
        "reason": "used -g_chi chi |DH|^2 instead of -2 g_chi chi |DH|^2 (missing factor 2 in exp(-2 chi/f))",
    },
    "old_one_pass": {
        "Gamma_HH_GeV": 37.8258, "T_reh_GeV": 5.188448261437802e9,
        "N": 51.28948, "M_CHI_used_GeV": 3.25e13,
        "superseded": True,
    },
}
(Path(__file__).resolve().parent / "chi_to_hh_check.json").write_text(
    json.dumps(out, indent=2) + "\n", encoding="utf-8"
)
print(json.dumps(out, indent=2))
