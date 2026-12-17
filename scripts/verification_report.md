# Numerical claims audit

Every quantitative claim in `main.tex` recomputed from the current
scripts.  This is the reverse direction of `audit_tex_numbers.py`: that script
looks for *superseded* values, this one checks that the values that *are*
printed are correct.

## Summary

- Claims checked: **152** (0 skipped: source artefact absent)
- Failures: **0**

| section | claims | failures |
|---|---|---|
| III inflation | 23 | 0 |
| IV reheating | 9 | 0 |
| V dark matter | 50 | 0 |
| VI dark energy | 27 | 0 |
| VIII embedding | 15 | 0 |
| VII embedding | 3 | 0 |
| XII discussion | 6 | 0 |
| II model scales | 12 | 0 |
| App D residual budget | 7 | 0 |

## Claims

| section | quantity | where | printed | recomputed | dev | tol | verdict |
|---|---|---|---|---|---|---|---|
| III inflation | lambda0 at N=50 | abstract / Table I | 6.7e-08 | 6.69701e-08 | 4.46e-04 | 5e-03 | OK |
| III inflation | n_s at N=50 | abstract / Table I | 0.9616 | 0.961582 | 1.85e-05 | 1e-04 | OK |
| III inflation | r at N=50 | abstract / Table I | 0.00425 | 0.00424915 | 2.00e-04 | 3e-03 | OK |
| III inflation | n_s at N=55 | Table I | 0.965 | 0.964988 | 1.22e-05 | 1e-04 | OK |
| III inflation | r at N=55 | Table I | 0.00355 | 0.00354605 | 1.11e-03 | 3e-03 | OK |
| III inflation | H_inf at N=50 | text / Table I | 1.64e+13 | 1.6388e+13 | 7.32e-04 | 5e-03 | OK |
| III inflation | m_chi at N=50 | text / Table I | 3.25e+13 | 3.25327e+13 | 1.01e-03 | 5e-03 | OK |
| III inflation | V0 | Sec. III | 4.78e+63 | 4.77718e+63 | 5.91e-04 | 5e-03 | OK |
| III inflation | beta_p | Eq. (Nint) | 0.8104 | 0.810435 | 4.31e-05 | 5e-04 | OK |
| III inflation | x_end | App. D0 | 0.76367 | 0.763665 | 6.15e-06 | 1e-04 | OK |
| III inflation | eps_H(x_end) | App. D0 | 0.4988 | 0.498766 | 6.90e-05 | 5e-04 | OK |
| III inflation | V_end/V0 | App. D0 | 0.2852 | 0.285204 | 1.53e-05 | 5e-04 | OK |
| III inflation | K_end/V_end | Sec. III / App. D0 | 0.1994 | 0.199408 | 3.89e-05 | 5e-04 | OK |
| III inflation | rho_end/V_end | Sec. III | 1.1994 | 1.19941 | 6.47e-06 | 5e-04 | OK |
| III inflation | max r over the 2-sigma band | Sec. III | 0.0052 | 0.00518558 | 2.77e-03 | 2e-02 | OK |
| III inflation | f_NL^local | Sec. III (non-Gaussianity) | -0.02 | -0.0160074 | 9.67e-02 dec | 5e-01 | OK |
| III inflation | N_max (proper rho_end ceiling) | Sec. III / App. D0 | 55.6 | 55.623 | 4.14e-04 | 2e-03 | OK |
| III inflation | N_max (naive V_end^{1/4} ceiling) | App. D0 | 55.9 | 55.902 | 3.55e-05 | 2e-03 | OK |
| III inflation | T_reh*(50) | Sec. III / Table I | 1.1e+08 | 1.0588e+08 | 3.75e-02 | 5e-02 | OK |
| III inflation | T_reh*(56) | Sec. III | 7.8e+15 | 7.71956e+15 | 1.03e-02 | 5e-02 | OK |
| III inflation | T_reh*(51) | App. A / Table I | 2.2e+09 | 2.16581e+09 | 1.55e-02 | 5e-02 | OK |
| III inflation | T_reh~1e9 GeV maps to N | abstract / Sec. III | 50.7 | 50.7485 | 9.56e-04 | 2e-03 | OK |
| III inflation | T_reh~2.1e8 GeV maps to N | Table 2 row 2 | 50.23 | 50.2283 | 3.45e-05 | 2e-03 | OK |
| IV reheating | T_reh^inst at N=50 | Sec. IV | 2.6e+15 | 2.61178e+15 | 4.53e-03 | 2e-02 | OK |
| IV reheating | T_reh^inst at N=56 | Sec. III (ceiling that excludes N>=56) | 2.5e+15 | 2.47324e+15 | 1.07e-02 | 2e-02 | OK |
| IV reheating | alpha_s(m_chi) | Sec. IV | 0.0262 | 0.0262351 | 1.34e-03 | 5e-03 | OK |
| IV reheating | Gamma_chi->gg | Sec. IV | 0.065 | 0.0648233 | 2.72e-03 | 5e-02 | OK |
| IV reheating | T_reh^(anomaly) | Sec. IV | 2.1e+08 | 2.14787e+08 | 2.28e-02 | 5e-02 | OK |
| IV reheating | parametric-resonance q (top) | Sec. IV | 2.8e-23 | 2.82783e-23 | 4.29e-03 dec | 5e-01 | OK |
| IV reheating | Gamma_therm/H at T=1e9 | Sec. IV / Sec. XII | 1.4e+06 | 1.01027e+06 | 1.42e-01 dec | 5e-01 | OK |
| IV reheating | alpha_s at T=1e9 GeV | Sec. XII #17 | 0.038 | 0.0376769 | 8.50e-03 | 5e-02 | OK |
| V dark matter | Phi_V | Sec. V | 7.31e+17 | 7.3087e+17 | 1.78e-04 | 5e-03 | OK |
| V dark matter | g (transition-only baseline) | Sec. V (labelled baseline) | 1e-07 | 1.02734e-07 | 2.73e-02 | 5e-02 | OK |
| V dark matter | m_psi (transition-only baseline) | Sec. V (labelled baseline) | 7.5e+10 | 7.50852e+10 | 1.14e-03 | 5e-02 | OK |
| V dark matter | m_psi/H_inf (transition-only baseline) | Sec. V (labelled baseline) | 0.0046 | 0.00458172 | 3.97e-03 | 5e-02 | OK |
| V dark matter | lambda_fs anchor | abstract / Table 2 | 9.5e-20 | 9.52219e-20 | 2.34e-03 | 5e-02 | OK |
| V dark matter | lambda_fs bound margin [orders] | Sec. V | 17.5 | 18.0213 | 2.98e-02 | 5e-02 | OK |
| V dark matter | m_psi/H_inf from the mode equation | Sec. V | 0.0046 | 0.00458172 | 3.97e-03 | 5e-02 | OK |
| V dark matter | band: Delta N | Sec. V | 1.5 | 1.52582 | 1.72e-02 | 3e-02 | OK |
| V dark matter | band: Delta n_s | Sec. V | 0.0011 | 0.00110883 | 8.03e-03 | 5e-02 | OK |
| V dark matter | band: Delta r / r | Sec. V | 0.055 | 0.0554038 | 7.34e-03 | 5e-02 | OK |
| V dark matter | band: g ratio | Sec. V | 10 | 10 | 1.78e-16 | 1e-03 | OK |
| V dark matter | g window lower edge (T=1e9 row) | Sec. V / Table 2 | 4.7e-08 | 4.70786e-08 | 1.67e-03 | 5e-02 | OK |
| V dark matter | g window upper edge (T=1e8 row) | Sec. V / Table 2 | 1.5e-07 | 1.48876e-07 | 7.50e-03 | 5e-02 | OK |
| V dark matter | m_psi window lower edge (T=1e9 row) | Sec. V / Table 2 | 3.4e+10 | 3.44084e+10 | 1.20e-02 | 5e-02 | OK |
| V dark matter | exact-background g window, low edge (T=1e9 row x 1.48) | Sec. V | 7e-08 | 6.98087e-08 | 2.73e-03 | 5e-02 | OK |
| V dark matter | exact-background g window, high edge (T=1e8 row x 1.48) | Sec. V | 2.2e-07 | 2.20754e-07 | 3.43e-03 | 5e-02 | OK |
| V dark matter | exact-background m_psi window, low edge (T=1e9 row x 1.48) | Sec. V | 5e+10 | 5.10211e+10 | 2.04e-02 | 5e-02 | OK |
| V dark matter | exact-background m_psi window, high edge (T=1e8 row x 1.48) | Sec. V | 1.6e+11 | 1.61343e+11 | 8.39e-03 | 5e-02 | OK |
| V dark matter | dln(lambda_fs)/dln(m_psi) | Sec. V | -0.55 | -0.551347 | 2.45e-03 | 3e-02 | OK |
| V dark matter | g (exact background, primary) | abstract / Sec. V | 1.5e-07 | 1.48281e-07 | 1.15e-02 | 5e-02 | OK |
| V dark matter | m_psi (exact background, primary) | abstract / Sec. V | 1.1e+11 | 1.08374e+11 | 1.48e-02 | 5e-02 | OK |
| V dark matter | m_psi/H_inf (exact background) | abstract / Sec. V | 0.0066 | 0.00661302 | 1.97e-03 | 5e-02 | OK |
| V dark matter | condensate enhancement R = n_exact/n_avg | Sec. V / App. D0 | 1.24 | 1.24197 | 1.59e-03 | 3e-02 | OK |
| V dark matter | g_exact/g_avg (condensate effect) | Sec. V | 0.9 | 0.901555 | 1.73e-03 | 3e-02 | OK |
| V dark matter | transition baseline factor (n_p2/n_avg) | Sec. V / App. D0 | 2.7 | 2.71597 | 5.92e-03 | 5e-02 | OK |
| V dark matter | transition-shape systematic in g (sqrt of the n-space factor) | abstract / Sec. V | 1.6 | 1.64472 | 2.80e-02 | 5e-02 | OK |
| V dark matter | Table-2 multiplier g_exact/g_transition_only | Sec. V / Table 2 | 1.48 | 1.48281 | 1.90e-03 | 3e-02 | OK |
| V dark matter | V1 anchor: p=2 reproduction at the 1e-9 level | App. D0 | 1 | 1 | 0.00e+00 | 1e-09 | OK |
| V dark matter | massless limit (conformal invariance) | App. D0 | 0 | 0 | 0.00e+00 | 1e-12 | OK |
| V dark matter | unitarity drift within the printed 1e-12 bound | App. D0 | 1 | 1 | 0.00e+00 | 1e-09 | OK |
| V dark matter | sigma_psiN (graviton exchange) | Sec. V (direct detection) | 1e-104 | 1.75347e-104 | 2.44e-01 dec | 5e-01 | OK |
| V dark matter | g at kinematic closure (m_psi = m_chi/2) | Sec. IV / Sec. V | 1 | 1 | 0.00e+00 | 1e-09 | OK |
| V dark matter | Bogoliubov exponent audit present | Sec. V | 1 | 1 | 0.00e+00 | 1e-09 | OK |
| VI dark energy | m_chi/H0 [orders] | Sec. VI | 55 | 55.3547 | 6.45e-03 | 2e-02 | OK |
| VI dark energy | Delta w (quantum) exponent | Sec. VI | 121 | 120.769 | 1.91e-03 | 2e-02 | OK |
| VI dark energy | Delta w (Ricci) exponent | Sec. VI | 111 | 110.709 | 2.62e-03 | 2e-02 | OK |
| VI dark energy | overclosure bound rho_cond/V_c | Sec. VI | 0.39 | 0.387994 | 5.14e-03 | 5e-02 | OK |
| VI dark energy | V_c [GeV^4] | Sec. VI | 2.5e-47 | 2.51117e-47 | 4.47e-03 | 2e-02 | OK |
| VI dark energy | rho_DM^(0) [GeV^4] | Sec. VI / App. D5c | 9.7e-48 | 9.7432e-48 | 4.45e-03 | 2e-02 | OK |
| VIII embedding | Delta lambda0 | Sec. VIII E | 3e-14 | 3.06737e-14 | 9.65e-03 dec | 5e-01 | OK |
| VIII embedding | Delta xi (quartic drive) | Sec. VIII E (Eq. dxilam) | 8.5e-07 | 8.34616e-07 | 7.93e-03 dec | 5e-01 | OK |
| VIII embedding | Delta xi (Yukawa), g=1.5e-07 | Sec. VIII E (Eq. dxig) | 9.1e-14 | 9.13387e-14 | 1.61e-03 dec | 5e-01 | OK |
| VIII embedding | Delta xi (Yukawa), g=2.3e-05 | Sec. VIII E (Eq. dxig) | 2.2e-09 | 2.19756e-09 | 4.83e-04 dec | 5e-01 | OK |
| VIII embedding | Delta xi (Yukawa), g=1.0e-04 | Sec. VIII E (Eq. dxig) | 4.2e-08 | 4.15417e-08 | 4.77e-03 dec | 5e-01 | OK |
| VIII embedding | quartic / Yukawa dominance | Sec. VIII E | 9e+06 | 9.13759e+06 | 6.59e-03 dec | 5e-01 | OK |
| VIII embedding | prefactor (xi - 1/6) at xi=1 | Sec. VIII E | 0.83 | 0.833333 | 1.74e-03 dec | 5e-01 | OK |
| VIII embedding | prefactor (xi - 1/6) at xi=100 | Sec. VIII E | 99.8 | 99.8333 | 1.45e-04 dec | 5e-01 | OK |
| VIII embedding | Delta xi(xi) at xi=1 | Sec. VIII E | 6.5e-08 | 6.51215e-08 | 8.11e-04 dec | 5e-01 | OK |
| VIII embedding | Delta xi(xi) at xi=100 | Sec. VIII E | 7.8e-06 | 7.80155e-06 | 8.65e-05 dec | 5e-01 | OK |
| VIII embedding | Delta xi(xi=11.1) <= 1e-6 (bound holds) | Sec. VIII E | 1 | 1 | 0.00e+00 | 1e-09 | OK |
| VII embedding | threshold suppression (chi) | Sec. VII | 2.2e-08 | 2.19932e-08 | 1.35e-04 dec | 5e-01 | OK |
| VII embedding | threshold suppression (psi) | Sec. VII | 2.4e-13 | 2.44061e-13 | 7.29e-03 dec | 5e-01 | OK |
| VII embedding | delta lambda_PhiH (gravity-induced portal) | Sec. VII | 6e-17 | 5.68032e-17 | 5.33e-02 | 2e-01 | OK |
| XII discussion | sigma_psipsi/m_psi (graviton exchange) | Sec. XII (i) | 1e-69 | 1.06599e-69 | 2.78e-02 dec | 5e-01 | OK |
| XII discussion | bullet-cluster margin [orders] | Sec. XII (i) | 69 | 68.9722 | 4.02e-04 | 2e-02 | OK |
| XII discussion | Tremaine-Gunn Q | Sec. XII (ii) | 1.4e+44 | 1.37944e+44 | 6.43e-03 dec | 5e-01 | OK |
| XII discussion | spectral running alpha_s | Sec. XII (xiv) | -0.0008 | -0.0008 | 0.00e+00 dec | 5e-01 | OK |
| XII discussion | Delta w quartic chain (Discussion #14) | Sec. XII (#14) | 2e-231 | 2.07226e-231 | 1.54e-02 dec | 5e-01 | OK |
| XII discussion | N at which r = 0.01 | Sec. III (LiteBIRD) | 32 | 31.6805 | 9.98e-03 | 5e-02 | OK |
| II model scales | m_Phi = sqrt(2 lam0) Phi_V | Sec. II / V / VIII | 2.7e+14 | 2.67483e+14 | 9.32e-03 | 5e-02 | OK |
| II model scales | U^(1/4) = V0^(1/4) | Sec. III / App. A | 8.3e+15 | 8.31367e+15 | 1.65e-03 | 5e-02 | OK |
| II model scales | V_end^(1/4) | Sec. IV | 6.1e+15 | 6.0755e+15 | 1.75e-03 dec | 5e-01 | OK |
| II model scales | Gamma(chi -> tt) / m_chi | Sec. II E | 5e-35 | 1.64892e-35 | 4.82e-01 dec | 5e-01 | OK |
| II model scales | Gamma(chi -> tt) absolute | Sec. II E | 1.5e-21 | 5.36439e-22 | 4.47e-01 dec | 5e-01 | OK |
| II model scales | V_end (absolute) | Sec. III | 1.36e+63 | 1.36247e+63 | 1.82e-03 | 5e-03 | OK |
| II model scales | rho_end (absolute) | Sec. IV | 1.64e+63 | 1.63416e+63 | 3.56e-03 | 5e-03 | OK |
| II model scales | K_end (absolute) | Sec. III | 2.7e+62 | 2.71688e+62 | 6.25e-03 | 5e-02 | OK |
| II model scales | Lambda_J = M_Pl / xi | Sec. II E / Sec. VII | 2.2e+17 | 2.19369e+17 | 2.87e-03 | 5e-02 | OK |
| II model scales | m_chi / H_0 today | Sec. VI / App. D | 2.3e+55 | 2.26283e+55 | 1.62e-02 | 5e-02 | OK |
| II model scales | m_chi / H at the model T_reh | App. D (quasi-static) | 5e+14 | 5.2501e+14 | 2.12e-02 dec | 5e-01 | OK |
| II model scales | wall tension sigma_wall | Sec. II F | 1e+50 | 9.52543e+49 | 2.11e-02 dec | 5e-01 | OK |
| IV reheating | initial gravitational pulse rho_rad(a_end) | Sec. IV | 4e+50 | 3.8063e+50 | 4.84e-02 | 1e-01 | OK |
| V dark matter | heavy-branch closure mass m_psi = 3.1 H_inf | Sec. V | 5.1e+13 | 5.08028e+13 | 3.87e-03 | 5e-02 | OK |
| V dark matter | heavy-branch closure coupling g = m_psi / Phi_V | Sec. V | 6.9e-05 | 6.951e-05 | 7.39e-03 | 5e-02 | OK |
| V dark matter | de Sitter closure g = H_inf / (2 pi Phi_V) | Sec. V | 3.6e-06 | 3.56867e-06 | 8.70e-03 | 5e-02 | OK |
| V dark matter | rho_psi at production (T_reh = 1e9 row) | Sec. V | 9.5e+44 | 9.5485e+44 | 5.10e-03 | 5e-02 | OK |
| V dark matter | rho_psi / rho_end | Sec. V | 5.8e-19 | 5.84305e-19 | 7.42e-03 | 5e-02 | OK |
| V dark matter | n_psi / H_inf^3 (exact background) | Sec. V | 9.5e-06 | 9.53262e-06 | 3.43e-03 | 5e-02 | OK |
| V dark matter | n_psi / H_inf^3 (transition-only baseline) | Sec. V | 1.4e-05 | 1.37589e-05 | 1.72e-02 | 5e-02 | OK |
| V dark matter | adiabaticity numerator m_Phi Phi_osc / Phi_V^2 | Sec. V | 0.00044 | 0.000292783 | 1.77e-01 dec | 5e-01 | OK |
| V dark matter | adiabaticity parameter at g_exact | Sec. V | 3000 | 1974.51 | 1.82e-01 dec | 5e-01 | OK |
| V dark matter | adiabaticity ratio light / heavy branch | Sec. V | 470 | 468.772 | 2.61e-03 | 5e-02 | OK |
| V dark matter | heavy-branch Omega_psi at m/H = 3 (low end) | Sec. V | 1600 | 1685.08 | 5.32e-02 | 1e-01 | OK |
| V dark matter | heavy-branch overproduction ratio | Sec. V | 6000 | 6358.78 | 2.52e-02 dec | 5e-01 | OK |
| V dark matter | heavy-branch required T_reh | Sec. V | 30000 | 33024.9 | 4.17e-02 dec | 5e-01 | OK |
| V dark matter | g at the T_reh = 1e10 row | Sec. V | 1.5e-08 | 1.48876e-08 | 7.50e-03 | 5e-02 | OK |
| V dark matter | m_psi at the T_reh = 1e10 row | Sec. V | 1.1e+10 | 1.08809e+10 | 1.08e-02 | 5e-02 | OK |
| V dark matter | lambda_fs order (abstract rounding) | abstract / Sec. V | 1e-19 | 9.52219e-20 | 2.13e-02 dec | 5e-01 | OK |
| V dark matter | m_chi order (decade rounding) | abstract / Secs. II-VIII | 1e+13 | 3.25327e+13 | 5.12e-01 dec | 6e-01 | OK |
| VI dark energy | V_0 / V_c hierarchy | abstract / VI / XII | 1e+110 | 1.90237e+110 | 2.79e-01 dec | 5e-01 | OK |
| VI dark energy | radiative correction delta V_c (psi) | Sec. VI | 1e+42 | 8.7354e+41 | 5.87e-02 dec | 5e-01 | OK |
| VI dark energy | radiative correction delta V_c (chi) | Sec. VI | 1e+52 | 7.09348e+51 | 1.49e-01 dec | 5e-01 | OK |
| VI dark energy | tuning vs V_c (psi end) | Sec. VI | 1e+89 | 3.47861e+88 | 4.59e-01 dec | 5e-01 | OK |
| VI dark energy | tuning vs V_c (chi end) | Sec. VI | 1e+98 | 2.82477e+98 | 4.51e-01 dec | 5e-01 | OK |
| VI dark energy | frame factor (6 xi + 1)^2 | Sec. VI one-loop | 4600 | 4569.76 | 6.57e-03 | 5e-02 | OK |
| VI dark energy | m_chi (Einstein-frame scalar mass) | Sec. VI one-loop | 3.3e+13 | 3.25327e+13 | 1.42e-02 | 5e-02 | OK |
| VI dark energy | hard tadpole coefficient c = 2 rho_E^psi | Sec. VI one-loop | 1.8e+42 | 1.82947e+42 | 1.64e-02 | 5e-02 | OK |
| VI dark energy | tadpole displacement phi_min | Sec. VI one-loop | 4.8e-23 | 4.78701e-23 | 2.71e-03 | 5e-02 | OK |
| VI dark energy | Delta alpha/alpha (scenario ii, tadpole-dominated) | Sec. VI one-loop | 9.6e-23 | 9.57401e-23 | 2.71e-03 | 5e-02 | OK |
| VI dark energy | tuning vs V_c (chi end, Jordan frame) | Sec. VI one-loop | 1e+102 | 1.29085e+102 | 1.11e-01 dec | 5e-01 | OK |
| VI dark energy | max-bias bounce action S_E | Sec. XII item (Phi=0) | 1e+11 | 1.00607e+11 | 2.63e-03 dec | 5e-01 | OK |
| VI dark energy | Delta w / w at the tadpole minimum | Sec. VI one-loop | 1e-54 | 1.23743e-54 | 9.25e-02 dec | 5e-01 | OK |
| VI dark energy | rho_cond(a_reh) bound, low edge | App. D5c | 5.2e-16 | 7.41252e-16 | 1.54e-01 dec | 5e-01 | OK |
| VI dark energy | rho_cond(a_reh) bound, high edge | App. D5c | 5.2e+35 | 7.41252e+35 | 1.54e-01 dec | 5e-01 | OK |
| VI dark energy | rho_cond(a_end) = m_chi^2 M_Pl^2 / 2 | App. D5c | 3e+63 | 3.13767e+63 | 4.59e-02 | 1e-01 | OK |
| VI dark energy | required suppression factor, low | App. D5c | 4e+27 | 4.23294e+27 | 2.46e-02 dec | 5e-01 | OK |
| VI dark energy | required suppression factor, high | App. D5c | 4e+78 | 4.23294e+78 | 2.46e-02 dec | 5e-01 | OK |
| VI dark energy | stable-condensate overclosure vs rho_DM | App. D5c | 1e+18 | 1.69042e+18 | 2.28e-01 dec | 5e-01 | OK |
| VI dark energy | stable-condensate rho_cond(a0)/V_c | App. D5c | 7e+17 | 6.55871e+17 | 2.83e-02 dec | 5e-01 | OK |
| VI dark energy | V_c order (decade rounding) | Sec. VI / VIII | 1e-47 | 2.51117e-47 | 4.00e-01 dec | 5e-01 | OK |
| VIII embedding | Coleman-Weinberg VEV shift | Sec. VIII E | 4e-10 | 4.24093e-10 | 6.02e-02 | 1e-01 | OK |
| VIII embedding | quartic VEV-shift coefficient lam0 / xi^2 | Sec. XII (field space) | 5.4e-10 | 5.43545e-10 | 6.56e-03 | 5e-02 | OK |
| VIII embedding | 2-loop gamma_Phi | Sec. VIII E | 1e-19 | 1.79855e-19 | 2.55e-01 dec | 5e-01 | OK |
| VIII embedding | c_3 cubic term of V_E | App. A | 1.8e+08 | 1.76128e+08 | 2.15e-02 | 5e-02 | OK |
| App D residual budget | Delta A / A today (Ricci) | Sec. VI / App. D5b | 6.3e-111 | 5.90046e-111 | 6.34e-02 | 1e-01 | OK |
| App D residual budget | delta Phi / Phi_V (Ricci, today) | App. D5 | 1e-111 | 1.95298e-111 | 2.91e-01 dec | 5e-01 | OK |
| App D residual budget | Delta w_Ricci mantissa | App. D5 / Sec. VI | 2e-111 | 1.95298e-111 | 1.03e-02 dec | 5e-01 | OK |
| App D residual budget | Delta alpha/alpha scenario (ii) | Sec. VI | 1e-110 | 5.90046e-111 | 2.29e-01 dec | 5e-01 | OK |
| App D residual budget | Delta w quantum fluctuations | App. D5b | 2e-121 | 1.70136e-121 | 7.02e-02 dec | 5e-01 | OK |
| App D residual budget | domain-wall suppression e^{-3N} | Sec. II / XII | 1e-66 | 8.78637e-67 | 5.62e-02 dec | 5e-01 | OK |
| App D residual budget | orders below DESI 3-sigma | App. D5b | 1e+108 | 5.12039e+107 | 2.91e-01 dec | 5e-01 | OK |

No failing claim.

## Notes on claims that pass

- **f_NL^local**: -5/12 (1-n_s) from the printed n_s; the manuscript quotes ~-0.02, which is the same decade but rounds up
- **T_reh*(51)**: guards the App. A verbatim listing, which once printed 1.4e9 with no source anywhere in the suite; Table I and the n_convention_results.json T_reh_selfcons entry give 2.166e9
- **T_reh^inst at N=56**: the ceiling falls as N^-1/2, so the N=56 value must lie BELOW the N=50 value quoted in Sec. IV
- **parametric-resonance q (top)**: q ~ (m_f/m_chi)^2; the electrons and gauge bosons sit further below still
- **Gamma_therm/H at T=1e9**: printed as Gamma_therm ~ 1.4e6 GeV with the one-loop running alpha_s(1e9)=0.0377 (same anchor chain as the Sec. IV alpha_s(m_chi)=0.0262; the retired hand estimate alpha_s~0.1 inflated this to ~1e7) against H ~ sqrt(pi^2 g_*/90) T^2/M_Pl ~ 1.4 GeV
- **alpha_s at T=1e9 GeV**: one-loop from alpha_s(m_Z)=0.1179, b_3=7; running the result back up to m_chi reproduces the printed 0.0262 to 1%
- **m_psi/H_inf from the mode equation**: the anchor of dm_gap_closure_test.json, i.e. the same number the light-branch scan converges to
- **dln(lambda_fs)/dln(m_psi)**: the manuscript quotes -0.54 to -0.55
- **transition baseline factor (n_p2/n_avg)**: the published transition-only n at the matching point (1.4e-5, Sec. V) over the exact-background avg baseline
- **Table-2 multiplier g_exact/g_transition_only**: g_avg/g_paper x g_exact/g_avg = 1.64 x 0.90; the exact value multiplies the transition-only window of Table 2
- **V1 anchor: p=2 reproduction at the 1e-9 level**: largest deviation of the three published-point reproductions: 9.70e-14
- **unitarity drift within the printed 1e-12 bound**: the manuscript writes '<=1e-12'; recomputed max drift 7.72e-13
- **sigma_psiN (graviton exchange)**: G_N^2 m_N^2 (hbar c)^2 with G_N = 1/(8 pi M_Pl^2); the manuscript prints a single significant figure and the conclusion is that this is ~58 orders below XENONnT
- **g at kinematic closure (m_psi = m_chi/2)**: the manuscript states m_psi >~ m_chi/2, i.e. g >~ few x 1e-5; computed 2.2256e-05, so 'few x 1e-5' holds
- **V_c [GeV^4]**: V_c = Omega_Lambda * rho_c with the manuscript's own Omega_Lambda = 0.683; 2.7e-47 would require Omega_Lambda = 0.73
- **rho_DM^(0) [GeV^4]**: = Omega_DM * rho_c with the manuscript's own Omega_DM = 0.265; 1.06e-47 would require Omega_DM = 0.288, and the two places that quoted it disagreed with each other
- **Delta lambda0**: 9 lambda0^2/(8 pi^2) x 60; this quantity had no source in the suite before the migration
- **quartic / Yukawa dominance**: at the abundance-matched g = 1.5e-7
- **Delta xi(xi) at xi=1**: the quoted range assumes g = 6.9e-5
- **Delta xi(xi=11.1) <= 1e-6 (bound holds)**: the manuscript states an upper bound; computed 8.544e-07
- **threshold suppression (chi)**: (m_chi/Lambda_J)^2 with Lambda_J = M_Pl/xi; an earlier draft printed a single <= 1e-10 bound, which this chi value exceeds by two orders
- **threshold suppression (psi)**: (m_psi/Lambda_J)^2 at the exact-background matched m_psi = 1.1e11 GeV
- **delta lambda_PhiH (gravity-induced portal)**: xi lambda0/(16 pi^2) (m_Phi/M_Pl)^2; an earlier draft printed ~1e-15, two orders too large
- **sigma_psipsi/m_psi (graviton exchange)**: G_N^2 m_psi (hbar c)^2 / G_PER_GEV with the same G_N and the same (hbar c)^2 convention as sigma_psiN; this entry had no source before this migration
- **bullet-cluster margin [orders]**: the manuscript writes '~69 orders below the bullet-cluster bound'; the printed cross section must move with it
- **Tremaine-Gunn Q**: Q = rho/sigma_v^3 = m_psi^4 with rho = m_psi H_inf^3 and sigma_v = H_inf/m_psi; also had no source before
- **spectral running alpha_s**: attractor closed form -2/N^2 at the locked N=50
- **Delta w quartic chain (Discussion #14)**: (lambda0/xi^2)(H0/m_chi)^4 with the Sec. VI Ricci displacement; the draft chain 1e-6 * (1e-46)^2 = 1e-98 was internally inconsistent
- **N at which r = 0.01**: exact slow-roll inversion; the manuscript writes N ~ 32, outside the Planck band
- **m_chi / H at the model T_reh**: replaces the erroneous 'never below 1e50'
- **initial gravitational pulse rho_rad(a_end)**: the seed bath residual_quintessence.py actually integrates; the manuscript quotes the order
- **adiabaticity numerator m_Phi Phi_osc / Phi_V^2**: Phi_osc = 0.8 Phi_V (Eq. adiab); the printed 4.4e-4 corresponds to a slightly larger amplitude
- **adiabaticity ratio light / heavy branch**: the numerator cancels: this is g_heavy / g_exact
- **m_chi order (decade rounding)**: decade rounding of the locked 3.25e13 GeV
- **radiative correction delta V_c (psi)**: m^4/(16 pi^2); the sweep moved the printed decade from 1e41, which the exact m_psi exceeds by 0.94 dec
- **m_chi (Einstein-frame scalar mass)**: printed as m_Phi / sqrt(6 xi + 1); the Jordan-frame value 2.7e14 is the registered m_Phi claim
- **hard tadpole coefficient c = 2 rho_E^psi**: route: computed from the printed g = 1.5e-7; the exact-background matching gives m_psi = 1.0837e11 (g = 1.4828e-7), 4.8% lower in c -- the residual is the 2-3 sig-fig rounding of the printed coupling
- **tadpole displacement phi_min**: same g-rounding route as the tadpole coefficient
- **max-bias bounce action S_E**: thin-wall S_E at eps = V_0; the Z2 bias eps vanishes identically, so this bounds any conceivable bias
- **required suppression factor, low**: the sweep replaced the printed 2e26, which disagreed with this sentence's own rho_cond(a_end) by 29x
- **Delta w quantum fluctuations**: the manuscript's own chain: rho_quant ~ 3H0^4/(16 pi^2) << V_c, so Delta w <= H0^4/V_c (the prefactor is dropped inside the inequality)
- **domain-wall suppression e^{-3N}**: the sweep moved the printed decade from 1e-65

Runtime: 0.04 s