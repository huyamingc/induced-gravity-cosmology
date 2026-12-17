#!/usr/bin/env python3
"""Audit the tree-level normalisation of the derivative-Higgs channel.

Type: AUDIT

Starting from the paper's own Einstein-frame kinetic term

    L_kin = 1/2 (d chi)^2 + Omega^{-2} |D H|^2 ,
    Omega = exp(phi),  d chi/d phi = M_Pl sqrt(6 + 1/xi),

one has Omega^{-2} = exp(-2 chi / f) with f = M_Pl sqrt(6+1/xi).
Its linear term is -2 chi/f |DH|^2 = -2 g_chi chi |DH|^2 (with the
paper's g_chi = 1/f), NOT -g_chi chi |DH|^2.

This script:
  1. verifies the Taylor coefficient with SymPy;
  2. recomputes the self-consistent fixed point and the DM rematch with
     the corrected total width Gamma = g_chi^2 m_chi^3 / (8 pi);
  3. writes scripts/tree_normalization_recheck.json (does NOT overwrite
     the current v3 benchmark JSON or any audited gate).

This file is retained as the reproducible audit of the fix.  The scripts and
main.tex were switched to the corrected 8 pi branch on 2026-12-17 after
author confirmation of the derivation.  factor=1 below is the old 32 pi
branch; factor=4 is the corrected branch.
"""
from __future__ import annotations

import json
import math
from pathlib import Path

import sympy as sp

ROOT = Path(__file__).resolve().parents[1]

XI = 11.1
M_PL = 2.435e18
G_STAR = 106.75
BETA_O2 = 6.0 + 1.0 / XI
PREF = (90.0 / (math.pi ** 2 * G_STAR)) ** 0.25


def symbolic_check():
    x, f = sp.symbols("x f", positive=True)
    # coefficient of 1/2 (d h)^2 for the radial mode (|DH|^2 = 1/2 (dh)^2)
    L_radial = sp.Rational(1, 2) * sp.exp(-2 * x / f)
    cubic = sp.series(L_radial, x, 0, 2).removeO()
    c1 = sp.expand(cubic).coeff(x)  # coefficient of x (dh)^2
    # Feynman rule for c1*x*(dh)^2: i * (2 c1) * (i p1).(i p2)
    # = -2 i c1 p1.p2.  With gchi = 1/f the ratio to i gchi p1.p2 is +2.
    vertex_factor = sp.simplify(-2 * c1)
    relative = sp.simplify(vertex_factor * f)
    return {
        "L_radial_series": str(cubic),
        "coefficient_of_x_dh2": str(c1),
        "vertex_factor_relative_to_i_gchi_p1dotp2": str(relative),
        "conclusion": ("true coefficient is -gchi (not -gchi/2) for one real "
                       "component; amplitude and width are 2x and 4x the "
                       "current manuscript values"),
    }


def load_tables():
    rows = json.loads((ROOT / "scripts" / "treh_error_band.json").read_text(encoding="utf-8"))["rows"]
    pairs = sorted((r["T_reh_GeV"], r["N"]) for r in rows)
    byN = sorted((r["N"], r["lambda0"]) for r in rows)
    byN_ns = sorted((r["N"], r["ns"], r["r"]) for r in rows)
    d = json.loads((ROOT / "scripts" / "psi_mode_oscillating.json").read_text(encoding="utf-8"))
    return rows, pairs, byN, byN_ns, d


def N_for_T(T, pairs):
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


def lam_of_N(N, byN):
    for (n1, v1), (n2, v2) in zip(byN, byN[1:]):
        if n1 <= N <= n2:
            return v1 + (v2 - v1) * (N - n1) / (n2 - n1)
    raise ValueError(N)


def ns_r_of_N(N, byN_ns):
    for (n1, s1, r1), (n2, s2, r2) in zip(byN_ns, byN_ns[1:]):
        if n1 <= N <= n2:
            q = (N - n1) / (n2 - n1)
            return s1 + q * (s2 - s1), r1 + q * (r2 - r1)
    raise ValueError(N)


def mchi_of_N(N, byN):
    lam = lam_of_N(N, byN)
    return math.sqrt(2.0 * lam * M_PL**2 / (XI**2 * BETA_O2))


def solve(factor, pairs, byN, byN_ns):
    """factor=1 reproduces current v3; factor=4 is the corrected width."""
    N = 51.29
    for i in range(100):
        mchi = mchi_of_N(N, byN)
        gamma = factor * mchi**3 / (32.0 * math.pi * M_PL**2 * BETA_O2)
        T = PREF * math.sqrt(gamma * M_PL)
        Nnew = N_for_T(T, pairs)
        if abs(Nnew - N) < 1e-13:
            break
        N = Nnew
    lam = lam_of_N(N, byN)
    ns, r = ns_r_of_N(N, byN_ns)
    return dict(factor=factor, N=N, lambda0=lam, ns=ns, r=r,
                mchi=mchi, Gamma_GeV=gamma, T_reh_GeV=T,
                iterations=i)


def rematch(T_new, d):
    scan = d["scan"]
    m0 = d["matching"]["exact"]["m_over_Hinf"]
    n0 = d["matching"]["exact"]["n_over_H3"]
    H = d["constants"]["H_inf_GeV"]
    PhiV = d["constants"]["Phi_V_GeV"]
    T_old = 2.1e8
    ms = sorted(float(k) for k in scan)
    lnm = [math.log(x) for x in ms]
    lnn = [math.log(scan[f"{m:g}"]["exact"]) for m in ms]

    def n_at(m):
        x = math.log(m)
        for i in range(len(ms) - 1):
            if lnm[i] <= x <= lnm[i + 1]:
                q = (x - lnm[i]) / (lnm[i + 1] - lnm[i])
                return math.exp(lnn[i] + q * (lnn[i + 1] - lnn[i]))
        raise ValueError(m)

    def F(m):
        return m * n_at(m) / (m0 * n0) - T_old / T_new

    lo, hi = ms[0], ms[-1]
    if F(lo) * F(hi) > 0:
        raise RuntimeError("rematch bracket missing")
    for _ in range(200):
        mid = math.sqrt(lo * hi)
        if F(lo) * F(mid) <= 0:
            hi = mid
        else:
            lo = mid
    mstar = math.sqrt(lo * hi)
    return dict(m_over_Hinf=mstar, g=mstar * H / PhiV,
                m_psi_GeV=mstar * H, n_over_H3=n_at(mstar))


def main():
    sym = symbolic_check()
    rows, pairs, byN, byN_ns, d = load_tables()
    cur = solve(1, pairs, byN, byN_ns)
    cor = solve(4, pairs, byN, byN_ns)
    cor_rem = rematch(cor["T_reh_GeV"], d)
    cur_rem = rematch(cur["T_reh_GeV"], d)
    # simple fixed-mchi estimate at the current mchi
    mchi_cur = cur["mchi"]
    gamma_fixed = 4.0 * cur["Gamma_GeV"]

    out = dict(
        status="historical audit of the factor-4 fix; the corrected 8 pi branch is now used in main.tex and the v3 gates",
        symbolic=sym,
        current_v3=dict(**cur, rematch=cur_rem),
        corrected_factor4=dict(**cor, rematch=cor_rem),
        fixed_mchi_4x=dict(mchi=mchi_cur, Gamma_GeV=gamma_fixed,
                           T_reh_GeV=PREF * math.sqrt(gamma_fixed * M_PL)),
        note=("The corrected factor-4 fixed point is the value now stored in "
              "chi_to_hh_check.json as the active benchmark; the old 32-pi point is "
              "stored in superseded_wrong_32pi_point.  The proof is the kinetic-term expansion."),
    )
    (ROOT / "scripts" / "tree_normalization_recheck.json").write_text(
        json.dumps(out, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
    )
    print("SYMBOLIC:", sym)
    print("current:", {k: cur[k] for k in ("N", "T_reh_GeV", "Gamma_GeV", "mchi", "lambda0", "ns", "r")})
    print("corrected x4:", {k: cor[k] for k in ("N", "T_reh_GeV", "Gamma_GeV", "mchi", "lambda0", "ns", "r")})
    print("corrected rematch:", cor_rem)
    print("Wrote scripts/tree_normalization_recheck.json")


if __name__ == "__main__":
    main()
