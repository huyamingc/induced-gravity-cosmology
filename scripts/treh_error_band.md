# T_reh error band: how much of (n_s, r) and (g, m_psi) depends on reheating

Propagates a band of $T_{\rm reh}$ through the paper's own locked-$N$ matching
(`lock_n_convention.py`) and through the light-branch abundance scaling
$m_\psi n_\psi\propto m_\psi^{2}\Rightarrow g\propto T_{\rm reh}^{-1/2}$
(Sec. V), then re-evaluates the paper's coldness diagnostic
(`dm_gap_closure_test.free_streaming_length`).

Anchors reused: $g_\star=1.0273e-07$ at $T_{\rm model}=2.100e+08$ GeV;
$\PhiV=7.3087e+17$ GeV; $\Hinf$ (locked $N=50$) $=1.6388e+13$ GeV.

## 1. The band

| $T_{\rm reh}$ [GeV] | $N$ | $n_s$ | $r$ | $\lambda_0$ | $H_{\rm inf}$ [GeV] | $g$ | $m_\psi$ [GeV] | $m_\psi/H_{\rm inf}$ | $m_\psi/T_{\rm reh}$ | $\lambda_{\rm fs}$ [Mpc] | cold? |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1.000e+08 | 49.98 | 0.96157 | 0.004252 | 6.702e-08 | 1.6394e+13 | 1.4888e-07 | 1.0881e+11 | 6.637e-03 | 1.088e+03 | 7.840e-20 | yes |
| 2.100e+08 | 50.23 | 0.96175 | 0.004213 | 6.639e-08 | 1.6317e+13 | 1.0273e-07 | 7.5085e+10 | 4.602e-03 | 3.575e+02 | 9.501e-20 | yes |
| 1.000e+09 | 50.74 | 0.96213 | 0.004132 | 6.510e-08 | 1.6157e+13 | 4.7079e-08 | 3.4408e+10 | 2.130e-03 | 3.441e+01 | 1.425e-19 | yes |
| 1.000e+10 | 51.51 | 0.96268 | 0.004017 | 6.326e-08 | 1.5927e+13 | 1.4888e-08 | 1.0881e+10 | 6.832e-04 | 1.088e+00 | 2.746e-19 | yes |

## 2. What the band does and does not change

- Over the whole band (a factor 1e+02 in $T_{\rm reh}$),
  $\Delta N=1.53$, $\Delta n_s=1.11e-03$, $\Delta r/r=0.055$.
- The dark-matter matching point moves by a factor 10.00 in $g$
  and in $m_\psi$, i.e. $g\in[1.49e-08,\,1.49e-07]$.
- The free-streaming length stays far below the warm-dark-matter bound
  ($0.1$ Mpc) for every probed temperature, so the light branch remains cold
  throughout the band; the relative shift in $m_\psi$ is what moves $g$, not
  a change of regime.
- The anchor row reproduces `dm_gap_closure_test.json` to 0.4%: that script evaluates $\Hinf$ at the locked $N=50$
  ($1.6388e+13$ GeV), whereas here $\Hinf$ is evaluated at the
  self-consistent $N=50.23$ ($1.6317e+13$ GeV). The difference is far inside
  the $\mathcal{O}(1)$ normalization uncertainty declared in the paper.

## 3. Derived relation check

Since $m_\psi=g\PhiV$ and $\PhiV=\MP/\sqrt{\xi}$, the dark-matter mass in
units of the inflationary Hubble scale is fixed by $(\xi,g)$ alone:

$$\frac{m_\psi}{\Hinf}=\frac{g}{\sqrt{\xi}}\,\frac{\MP}{\Hinf}.$$

| $T_{\rm reh}$ [GeV] | $(g/\sqrt{\xi})(\MP/\Hinf)$ | $m_\psi/\Hinf$ | residual |
|---|---|---|---|
| 1.000e+08 | 6.637126e-03 | 6.637126e-03 | 2.22e-16 |
| 2.100e+08 | 4.601685e-03 | 4.601685e-03 | 0.00e+00 |
| 1.000e+09 | 2.129609e-03 | 2.129609e-03 | 0.00e+00 |
| 1.000e+10 | 6.831690e-04 | 6.831690e-04 | 1.11e-16 |

## 4. Conclusions

1. **The inflationary predictions are robust against the reheating uncertainty.**
   Even a two-order-of-magnitude swing in $T_{\rm reh}$ moves $n_s$ by $\sim1e-03$,
   a small fraction of the Planck uncertainty, and $r$ by a few per cent.
   The quoted $(n_s,r)$ is therefore not hostage to the reheating history.
2. **The dark-matter matching point is the only quantity that responds.**
   $g$ and $m_\psi$ both scale as $T_{\rm reh}^{-1/2}$, i.e. a factor 10.0
   across the band -- the correct way to quote the result is a window, not a point.
3. **The light branch survives the whole band as cold dark matter**, so the
   oscillating-condensate branch (which can only add production, hence only
   lower $g$) shifts the matching point rather than invalidating it.

[runtime 0.1 s]
