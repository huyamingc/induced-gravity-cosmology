#!/usr/bin/env python3
"""Toy one-loop running of the SM Higgs field anomalous dimension from MZ to
the Higgs-inflaton mass scale.  This is ONLY a leading-log external-leg
estimate; it does not include the one-loop vertex, the dimension-5 operator
anomalous dimension, mixing, or finite terms.  It must not be quoted as the
O(g^2) width.
"""
import math
import numpy as np
from scipy.integrate import solve_ivp
from pathlib import Path

MZ = 91.1876
MU = 3.175538e13
# GUT-normalised g1 = sqrt(5/3) gY; approximate MS-bar values at MZ.
y0 = [0.460, 0.653, 1.218, 0.94]
names = ['g1_GUT', 'g2', 'g3', 'yt']

def rhs(t, v):
    g1, g2, g3, yt = v
    k = 1.0/(16.0*math.pi**2)
    dg1 = k * (41.0/10.0) * g1**3
    dg2 = k * (-19.0/6.0) * g2**3
    dg3 = k * (-7.0) * g3**3
    dyt = k * yt * (1.5*yt**2 - 8*g3**2 - 2.25*g2**2 - 0.85*g1**2)
    return [dg1, dg2, dg3, dyt]

t0, t1 = math.log(MZ), math.log(MU)
sol = solve_ivp(rhs, (t0, t1), y0, dense_output=True, rtol=1e-11, atol=1e-13)
# Integrate gamma_H = (9/4 g2^2 + 3/4 g1^2 - 3 yt^2)/(16 pi^2).
def gamma(t):
    g1, g2, g3, yt = sol.sol(t)
    return (2.25*g2*g2 + 0.75*g1*g1 - 3.0*yt*yt)/(16.0*math.pi**2)
ts = np.linspace(t0, t1, 20001)
vals = np.array([gamma(t) for t in ts])
# external-leg wave-function log: 2 int gamma dlnmu (convention gamma=d ln Z^{1/2}/dt)
I = np.trapezoid(2*vals, ts)
import json
out = {
    "status": "leading-log external-leg estimate only; NOT an O(g^2) width result",
    "MZ_GeV": MZ, "mu_GeV": MU, "ln_mu_over_MZ": t1-t0,
    "g1_GUT_end": float(sol.y[0,-1]), "g2_end": float(sol.y[1,-1]),
    "g3_end": float(sol.y[2,-1]), "yt_end": float(sol.y[3,-1]),
    "integral_gamma_H_dlnmu": float(np.trapezoid(vals, ts)),
    "two_integral_gamma_H_dlnmu": float(I),
    "external_leg_factor_exp_2int_gamma": float(math.exp(I)),
    "warning": "excludes vertex, operator mixing, finite terms, scheme matching",
}
path = Path(__file__).resolve().parent / "sm_higgs_anomalous_dim_estimate.json"
path.write_text(json.dumps(out, indent=2) + "\n", encoding="utf-8")
print(json.dumps(out, indent=2))
