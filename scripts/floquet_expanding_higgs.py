#!/usr/bin/env python3
"""First pass: Higgs derivative-coupling resonance on the actual oscillating
background (expansion + anharmonic phi(N)), linear only.

Background is regenerated with the same routines as
scripts/psi_mode_oscillating.py: _slowroll_grid_forward + copied
_oscillation_grid with chi(t) retained (the original does not return chi).

Higgs mode equation (unrescaled H, kinetic e^{-2 phi}|D H|^2):
 h_NN + (H_N/H + 3 - 2 phi_N) h_N + k^2/(a^2 H^2) h = 0.
We integrate two real basis solutions and report the largest amplitude
amplification; this is still not a Floquet exponent in cosmic time and not
backreaction-aware.  The goal is only to see whether the Minkowski band
survives when the real background and expansion are used.
"""
from __future__ import annotations
import json, math, sys
from pathlib import Path
import numpy as np
from scipy.integrate import solve_ivp

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts"))
import psi_mode_oscillating as pmo           # noqa: E402
br = pmo.br


def build_osc_background(n_num=5.0):
    """Copy of pmo._oscillation_grid with chi, chidot stored every dN_out."""
    Ns_sr, Hs_sr, chi_end, p_end, H_end, N_sr = pmo._slowroll_grid_forward(pmo.N_BACK)
    chidot_end = p_end * H_end
    V0 = pmo.br.V0_FID
    MP = pmo.br.M_P
    import math
    V_end = pmo.br.V_E(pmo.br.BETA_P * chi_end) / MP**4
    K_end = 0.5 * chidot_end**2
    Hend = math.sqrt((K_end + V_end) / 3.0)
    omega_max = pmo.br.BETA_P * math.sqrt(2.0 * V0 / MP**4)
    dt = (2*math.pi / omega_max) / 60.0
    t_end_guess = math.exp(1.5 * n_num) / (1.5 * Hend)

    def rhs(c, cd):
        x = pmo.br.BETA_P * c
        V = pmo.br.V_E(x) / MP**4
        dV = pmo.br.dV_E_dx(x) * pmo.br.BETA_P / MP**4
        H = math.sqrt((0.5*cd*cd + V)/3.0)
        return cd, -3.0*H*cd - dV, H

    chi, cd = chi_end, chidot_end
    Nacc = 0.0
    dN_out = 2e-4
    Ns, Hs, phis, phids, chis, cds = [0.0], [Hend], [0.5*pmo.br.BETA_P*chi_end], [0.5*pmo.br.BETA_P*chidot_end], [chi], [cd]
    next_store = dN_out
    t = 0.0
    while Nacc < n_num and t < 100.0 * t_end_guess:
        k1 = rhs(chi, cd)
        k2 = rhs(chi + 0.5*dt*k1[0], cd + 0.5*dt*k1[1])
        k3 = rhs(chi + 0.5*dt*k2[0], cd + 0.5*dt*k2[1])
        k4 = rhs(chi + dt*k3[0], cd + dt*k3[1])
        chi_n = chi + dt/6.0*(k1[0] + 2*k2[0] + 2*k3[0] + k4[0])
        cd_n = cd + dt/6.0*(k1[1] + 2*k2[1] + 2*k3[1] + k4[1])
        H_now = math.sqrt((0.5*cd*cd + pmo.br.V_E(pmo.br.BETA_P*chi)/MP**4)/3.0)
        Nacc += H_now*dt
        t += dt
        if Nacc >= next_store:
            Hn = math.sqrt((0.5*cd_n*cd_n + pmo.br.V_E(pmo.br.BETA_P*chi_n)/MP**4)/3.0)
            Ns.append(Nacc); Hs.append(Hn)
            phis.append(0.5*pmo.br.BETA_P*chi_n); phids.append(0.5*pmo.br.BETA_P*cd_n)
            chis.append(chi_n); cds.append(cd_n)
            next_store += dN_out
        chi, cd = chi_n, cd_n
    return (np.array(Ns), np.array(Hs), np.array(phis), np.array(phids),
            float(Hend), float(N_sr))


def main():
    Ns, Hs, phis, phids, Hend, Nsr = build_osc_background(5.0)
    # smooth derivatives wrt N
    dphi = np.gradient(phis, Ns)
    dH = np.gradient(Hs, Ns)
    # put phi_N directly from stored phidot/H instead (less numerical noise)
    phi_N = phids / Hs
    H_N = dH
    Hratio = Hend / 1.0  # unused; scan uses alpha = k/H_end
    def coeffs(N):
        H = np.interp(N, Ns, Hs)
        pN = np.interp(N, Ns, phi_N)
        hn = np.interp(N, Ns, H_N)
        return H, pN, hn

    def integrate(alpha, Nmax=4.5):
        # alpha = k/H_end; D = exp(-2N) alpha^2 Hend^2/H^2
        def fun(N, y):
            H, pN, hn = coeffs(N)
            # y = [h, h_N]
            c1 = hn/H + 3.0 - 2.0*pN
            c0 = math.exp(-2.0*N) * (alpha**2) * (Hend/H)**2
            return [y[1], -c1*y[1] - c0*y[0]]
        cols = []
        for j in range(2):
            y0 = [1.0, 0.0] if j == 0 else [0.0, 1.0]
            sol = solve_ivp(fun, [0.0, Nmax], y0, method="DOP853",
                            rtol=1e-8, atol=1e-10, t_eval=np.linspace(0, Nmax, 1001))
            cols.append(sol.y)  # 2 x n
        # amplitude of u = a^{3/2} e^{-phi} h relative to initial u-norm
        # use max over the trajectory after N=0.5 to avoid IC transient
        amp = []
        bounds = [(0.0, 0.5), (0.5, 1.0), (1.0, 2.0), (2.0, 3.0), (3.0, Nmax)]
        labels = ["0.0-0.5", "0.5-1.0", "1.0-2.0", "2.0-3.0", "3.0-Nmax"]
        win_amp = {label: 0.0 for label in labels}
        grid = np.linspace(0, Nmax, 1001)
        for col in cols:
            h = col[0]
            u = np.exp(1.5*grid)*np.exp(-np.interp(grid,Ns,phis))*h
            amp.append(np.max(np.abs(u)))
            for key, (a, b) in zip(labels, bounds):
                mask = (grid >= a) & (grid <= b)
                win_amp[key] = max(win_amp[key], float(np.max(np.abs(u[mask]))))
        return float(max(amp)), win_amp

    def baseline(alpha, Nmax=4.5):
        """same H(N), k, initial basis, but phi-derivative coupling set to zero."""
        def fun(N, y):
            H, pN, hn = coeffs(N)
            c1 = hn/H + 3.0
            c0 = math.exp(-2.0*N) * (alpha**2) * (Hend/H)**2
            return [y[1], -c1*y[1] - c0*y[0]]
        grid = np.linspace(0, Nmax, 1001)
        amps = []
        bounds = [(0.0, 0.5), (0.5, 1.0), (1.0, 2.0), (2.0, 3.0), (3.0, Nmax)]
        labels = ["0.0-0.5", "0.5-1.0", "1.0-2.0", "2.0-3.0", "3.0-Nmax"]
        win = {label: 0.0 for label in labels}
        for j in range(2):
            y0 = [1.0, 0.0] if j == 0 else [0.0, 1.0]
            sol = solve_ivp(fun, [0.0, Nmax], y0, method="DOP853",
                            rtol=1e-8, atol=1e-10, t_eval=grid)
            u = np.exp(1.5*grid) * sol.y[0]
            amps.append(np.max(np.abs(u)))
            for label, (a, b) in zip(labels, bounds):
                mask = (grid >= a) & (grid <= b)
                win[label] = max(win[label], float(np.max(np.abs(u[mask]))))
        return float(max(amps)), win

    alphas = [0.2,0.5,0.8,1.0,1.2,1.4,1.6,1.8,2.0,2.4,3.0]
    rows = []
    for a in alphas:
        amp, win = integrate(a)
        base, basewin = baseline(a)
        ratios = {k: (win[k]/basewin[k] if basewin[k] else 0.0) for k in win}
        rows.append({"alpha_k_over_Hend": a, "amp_u": amp, "amp_u_baseline": base,
                     "ratio": amp/base, "windows": win,
                     "window_ratios": ratios})
        print(f"alpha={a:.2f}  amp_u={amp:.4g} base={base:.4g} ratio={amp/base:.2f} "
              f"wr={{{', '.join(f'{k}:{v:.2f}' for k,v in ratios.items())}}}")
    out = {"H_end_MP": Hend, "N_sr": Nsr, "Nmax": 4.5,
           "phi_range": [float(phis.min()), float(phis.max())],
           "Ns_range": [float(Ns[0]), float(Ns[-1])],
           "rows": rows,
           "note": "linear, no backreaction; u=a^{3/2}e^{-phi}h amplitude"}
    (Path(__file__).resolve().parent / "floquet_expanding_higgs.json").write_text(
        json.dumps(out, indent=2)+"\n", encoding="utf-8")

if __name__ == "__main__":
    main()
