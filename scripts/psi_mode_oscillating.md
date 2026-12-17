# psi_mode_oscillating: transition + oscillating-condensate mode integration

Absolute normalization of the dark-matter relic abundance from the exact
Einstein-frame mode equation on the exact background (transition + condensate era).
Constant mass $m_\psi=g\Phi_V$ (identity $\Omega=\Phi/\Phi_V$); production driven by
$a(\eta)$ alone; Jordan-frame time-varying mass is the conformal image, not an added channel.

## Backgrounds

| diagnostic | value |
|---|---|
| H_end_over_Hinf | 0.584878 |
| H_start_over_Hinf | 0.962648 |
| endpoint_crosscheck_dchi | 3.76109e-05 |
| N_osc_numeric | 6 |
| w_mean_early_0.5_2 | 0.0269263 |
| a_max | 1.20261e+06 |

Slow-roll endpoint cross-checked against `background_and_reheating.slowroll_to_end`
(dchi = 3.76e-05); $H$ continuity at the transition verified
to 1e-8 by the two independent integrators.

## V1 anchor: p=2 reproduction of the published transition spectrum

| $m/H_{\rm inf}$ | ratio (this code / published) |
|---|---|
| 0.5 | 1.00000000 |
| 1 | 1.00000000 |
| 3 | 1.00000000 |

Bit-level reproduction (the numba core replicates the complex-valued prototype).

## V3/V4 validation battery

| check | result |
|---|---|
| massless limit (conformal invariance) | p2: 0.0e+00, avg: 0.0e+00, exact: 0.0e+00 |
| unitarity drift $|\|\alpha|^2+|\beta|^2-1|_{\max}$ | avg: 1.2e-13, exact: 1.7e-13, avg: 7.3e-13, exact: 7.7e-13 |
| m=0.0046 avg: dphase 0.04/0.02, 0.02/0.01 | 4.4e-04, 7.1e-04 |
| m=0.0046 avg: nk_pts 60/120, a_final x1.5, freeze 0.1/0.03/off | 0.9863, 0.9992, 1.0008, 1.0002 |
| m=0.0046 exact: dphase 0.04/0.02, 0.02/0.01 | 9.8e-04, 1.1e-03 |
| m=0.0046 exact: nk_pts 60/120, a_final x1.5, freeze 0.1/0.03/off | 0.9850, 0.9995, 0.9997, 0.9999 |
| m=3 avg: dphase 0.04/0.02, 0.02/0.01 | 4.7e-04, 4.9e-04 |
| m=3 avg: nk_pts 60/120, a_final x1.5, freeze 0.1/0.03/off | 0.9832, 1.0021, 0.9998, 1.0000 |
| m=3 exact: dphase 0.04/0.02, 0.02/0.01 | 1.9e-04, 6.6e-04 |
| m=3 exact: nk_pts 60/120, a_final x1.5, freeze 0.1/0.03/off | 0.9993, 1.0014, 0.9998, 1.0000 |

## Spectrum scan and condensate enhancement R(m)

| $m/H_{\rm inf}$ | $n/\overline{n}$ (avg) | $n/\overline{n}$ (exact) | R = exact/avg |
|---|---|---|---|
| 0.001 | 1.0087e-06 | 1.2786e-06 | 1.2677 |
| 0.003 | 3.1771e-06 | 3.9745e-06 | 1.2510 |
| 0.0046 | 5.1547e-06 | 6.4020e-06 | 1.2420 |
| 0.0075 | 8.8060e-06 | 1.0944e-05 | 1.2427 |
| 0.012 | 1.3326e-05 | 1.6540e-05 | 1.2412 |
| 0.025 | 3.0730e-05 | 3.7334e-05 | 1.2149 |
| 0.05 | 7.7988e-05 | 9.3326e-05 | 1.1967 |
| 0.1 | 1.8164e-04 | 2.1228e-04 | 1.1687 |
| 0.3 | 8.9376e-04 | 9.7305e-04 | 1.0887 |
| 1 | 3.4591e-03 | 3.9506e-03 | 1.1421 |
| 3 | 1.0381e-02 | 1.0231e-02 | 0.9855 |

R = exact/avg isolates the oscillating-condensate effect at fixed transition
(w-oscillation modulation + anharmonicity); it is +25% near the matching point
and falls toward unity at large $m_\psi$.

## Transition-modelling systematic (pao instantaneous splice vs. real descent)

The published transition-only spectrum (p2 background, $H=H_{\rm inf}$ up to an
instantaneous jump) is reproduced here to 2% ($n=1.375\times10^{-5}$ vs the quoted
$1.4\times10^{-5}$ at the matching point), but the real slow-roll descent gives a
smoothly evolving $H$: the p2 splice overstates the transition non-adiabaticity and
the true baseline is lower (avg $=5.15\times10^{-6}$, i.e. a factor ~2.7).  This is a
modelling systematic of the transition-only calculation, separate from R.

## Matching points at $T_{\rm reh}=2.1\times10^8$ GeV ($\Omega_\psi=0.265$)

| background | $m_\psi/H_{\rm inf}$ | $g$ | $m_\psi$ [GeV] |
|---|---|---|---|
| avg | 7.3351e-03 | 1.6447e-07 | 1.2021e+11 |
| exact | 6.6130e-03 | 1.4828e-07 | 1.0837e+11 |

- oscillating-condensate effect: $g_{\rm exact}/g_{\rm avg} = 0.9016$
- transition-modelling systematic: $g_{\rm avg}/g_{\rm paper} = 1.6447$
- net: $g = 1.483e-07$ vs the paper's transition-only value $1.0\times10^{-7}$

**Conclusion**: the absolute normalization is closed without a 3D lattice, at the
few-percent numerical level (convergence, unitarity, conformal limit all passed).
The abundance-matched coupling moves from $g\simeq1.0\times10^{-7}$ (transition-only,
instantaneous-splice modelling) to $g\simeq1.5\times10^{-7}$, i.e. an O(1) shift
dominated by the transition-shape systematic, partially offset (+25%) by the
oscillating-condensate contribution.  The paper's statement that the oscillating
branch can only push $g$ *downward* (upper-bound reading of L469) is reversed by
the transition-shape correction, which dominates and pushes $g$ upward.

Runtime: 143 s sequential, numba core.
