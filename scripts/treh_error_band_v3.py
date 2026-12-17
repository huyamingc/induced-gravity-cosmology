#!/usr/bin/env python3
"""T_reh window anchored at the v3 derivative-Higgs benchmark (COMPUTE/PAPER).

Recomputes the dark-matter light-branch window table for the current
benchmark. The N(T_reh) and inflation columns use the same locked-N matching
as `lock_n_convention.py`; the light-branch scaling is g ∝ T_reh^{-1/2},
anchored at the directly rematched value in `rematch_after_higgs.json`.
The separate `treh_error_band.py/.json` remains the frozen-v1 baseline.
"""
from __future__ import annotations

import json
import math
from pathlib import Path

import numpy as np

import dm_gap_closure_test as dm
import lock_n_convention as lk

HERE = Path(__file__).resolve().parent
XY = 11.1
T_GRID = [1.0e8, 1.0e9, 5.011162889631627e9, 1.0e10]
OUT_JSON = HERE / "treh_error_band_v3.json"
OUT_MD = HERE / "treh_error_band_v3.md"


def main() -> None:
    chi = json.loads((HERE / "chi_to_hh_check.json").read_text(encoding="utf-8"))
    rem = json.loads((HERE / "rematch_after_higgs.json").read_text(encoding="utf-8"))
    old = json.loads((HERE / "treh_error_band.json").read_text(encoding="utf-8"))["rows"]
    t_old = sorted(float(r["T_reh_GeV"]) for r in old)
    n_old = [float(r["N"]) for r in sorted(old, key=lambda r: r["T_reh_GeV"])]
    T_anchor = float(chi["T_reh_preferred_GeV"])
    g_anchor = float(rem["g_new"])
    phi_v = float(dm.PHI_V)

    rows = []
    for T in T_GRID:
        N = float(np.interp(math.log(T), [math.log(t) for t in t_old], n_old))
        p = lk.point(XY, N)
        g = g_anchor * math.sqrt(T_anchor / T)
        mpsi = g * phi_v
        m_over_h = mpsi / p["H_inf"]
        fs = dm.free_streaming_length(m_over_h, T)["lambda_fs_Mpc"]
        rows.append({
            "T_reh_GeV": T, "N": N, "ns": p["ns"], "r": p["r"],
            "lambda0": p["lambda0"], "H_inf_GeV": p["H_inf"],
            "g": g, "m_psi_GeV": mpsi,
            "m_psi_over_H_inf": m_over_h, "lambda_fs_Mpc": fs,
        })

    gs = [r["g"] for r in rows]
    summary = {
        "dN": max(r["N"] for r in rows) - min(r["N"] for r in rows),
        "dns": max(r["ns"] for r in rows) - min(r["ns"] for r in rows),
        "dr_over_r": (max(r["r"] for r in rows) - min(r["r"] for r in rows)) / rows[0]["r"],
        "g_ratio": max(gs) / min(gs),
    }
    payload = {
        "xi": XY, "T_grid_GeV": T_GRID,
        "anchor": {"T_reh_GeV": T_anchor, "g": g_anchor,
                   "m_over_H_inf": next(r["m_psi_over_H_inf"] for r in rows
                                       if abs(r["T_reh_GeV"] - T_anchor) <= 1e-3 * T_anchor)},
        "Phi_V_GeV": phi_v, "rows": rows, "summary": summary,
    }
    OUT_JSON.write_text(json.dumps(payload, indent=2) + "\n", encoding="utf-8")

    lines = [
        "# T_reh window anchored at the v3 derivative-Higgs benchmark", "",
        f"anchor: T={T_anchor:.6e} GeV, g={g_anchor:.6e}",
        f"g ∝ T_reh^(-1/2), m_psi = g Phi_V with Phi_V={phi_v:.6e} GeV.", "",
        "| T_reh [GeV] | N | n_s | r | lambda0 | H_inf [GeV] | g | m_psi [GeV] | lambda_fs [Mpc] |",
        "|---|---:|---:|---:|---:|---:|---:|---:|---:|",
    ]
    for r in rows:
        lines.append(
            f"| {r['T_reh_GeV']:.4e} | {r['N']:.2f} | {r['ns']:.5f} | {r['r']:.5f} | "
            f"{r['lambda0']:.3e} | {r['H_inf_GeV']:.3e} | {r['g']:.3e} | "
            f"{r['m_psi_GeV']:.3e} | {r['lambda_fs_Mpc']:.2e} |")
    lines += ["", f"summary: {summary}", ""]
    OUT_MD.write_text("\n".join(lines), encoding="utf-8")
    print(OUT_JSON)
    print(OUT_MD)


if __name__ == "__main__":
    main()
