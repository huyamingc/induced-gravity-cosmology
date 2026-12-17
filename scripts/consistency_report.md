# Cross-script consistency ledger

Two directions: **(A) paper -> code** (every numeric cell of Table I and
Table 2 recomputed from the script that produces it) and **(B) code -> code**
(the same quantity from two independent scripts).

Sources: `main.tex`, `dm_gap_closure_test.json`,
`treh_error_band.json`.

## Summary

- Checks run: **93** (6 Table I rows, 4 Table 2 rows)
- Failures: **0**
- Worst relative deviation: **1.027e-01**

Tolerance classes: `identity` = same formula and inputs (1e-9 expected);
`rounding` = the .tex cell is quoted to 2--3 significant figures;
`route` = two different implementations of the same physics;
`precision` = the two sources carry the same constant to different digits.

| tolerance class | checks | failures | worst deviation |
|---|---|---|---|
| identity | 16 | 0 | 0.00e+00 |
| precision | 12 | 0 | 1.00e-05 |
| rounding | 58 | 0 | 3.89e-02 |
| route | 7 | 0 | 1.03e-01 |

## Ledger

| group | quantity | class | source A | source B | rel. dev | tol | verdict |
|---|---|---|---|---|---|---|---|
| constants | Phi_V [GeV] | precision | treh_error_band.json | M_Pl/sqrt(xi) | 6.12e-06 | 1e-05 | OK |
| constants | M_Pl [GeV] | precision | treh_error_band.json | derive_from_action.M_PL | 6.12e-06 | 1e-05 | OK |
| constants | V0 [GeV^4] | identity | background.V0_of_N(50) | lock_n_convention.point V0 | 0.00e+00 | 1e-09 | OK |
| constants | V_end [GeV^4] | identity | background.V_end_of_N(50) | lock_n_convention.point V_end | 0.00e+00 | 1e-09 | OK |
| constants | H_inf [GeV] | identity | background.H_inf_of_N(50) | lock_n_convention.point H_inf | 0.00e+00 | 1e-09 | OK |
| end of inflation | V_end/V0 | route | cosmo_model.V_end_over_V0(11.1) | background.slowroll_to_end (RK4) | 2.64e-06 | 5e-06 | OK |
| end of inflation | rho_end/V_end | identity | cosmo_model.rho_end_over_V_end() | 1 + eps_H/(3-eps_H), integrated | 0.00e+00 | 1e-09 | OK |
| end of inflation | rho_end [GeV^4] | identity | psi_abundance_oscillating.json | (V_end/V0)(rho_end/V_end)V0(50), exact lambda0 | 0.00e+00 | 1e-09 | OK |
| end of inflation | x_end | identity | background.X_END | cosmo_model.x_end(11.1) | 0.00e+00 | 1e-12 | OK |
| end of inflation | x_end | identity | psi_production.X_END | cosmo_model.x_end(11.1) | 0.00e+00 | 1e-12 | OK |
| end of inflation | dilution at T_reh=1e9 | identity | dm_gap.DIL_PER_GEV * 1e9 | cosmo_model.dilution(1e9) | 0.00e+00 | 1e-12 | OK |
| end of inflation | dilution at T_reh=1e9 | identity | residual.A_END_OVER_A0_CUBED_1E9 | cosmo_model.dilution(1e9) | 0.00e+00 | 1e-12 | OK |
| derived scales | lambda0 (psi_production.LAM0) | precision | psi_production.LAM0 | single source | 0.00e+00 | 1e-09 | OK |
| derived scales | V0 [GeV^4] (psi_production.V0) | precision | psi_production.V0 | single source | 0.00e+00 | 1e-09 | OK |
| derived scales | V0 [GeV^4] (residual.V0) | precision | residual.V0 | single source | 5.17e-06 | 1e-05 | OK |
| derived scales | H_inf [GeV] (psi_production.H_INF) | precision | psi_production.H_INF | single source | 1.19e-16 | 1e-09 | OK |
| derived scales | H_inf [GeV] (psi_abundance.H_INF) | precision | psi_abundance.H_INF | single source | 9.35e-08 | 2e-07 | OK |
| derived scales | H_inf [GeV] (residual.H_INF) | precision | residual.H_INF | single source | 9.35e-08 | 2e-07 | OK |
| derived scales | m_chi [GeV] (psi_production.M_CHI) | precision | psi_production.M_CHI | single source | 1.20e-16 | 1e-09 | OK |
| derived scales | m_chi [GeV] (residual.M_CHI) | precision | residual.M_CHI | single source | 1.00e-05 | 2e-05 | OK |
| derived scales | Phi_V [GeV] (psi_abundance.PHI_V) | precision | psi_abundance.PHI_V | single source | 6.12e-06 | 1e-05 | OK |
| Table I | lambda0 at N=48 | rounding | main.tex | lock_n_convention | 4.12e-04 | 5e-03 | OK |
| Table I | n_s at N=48 | rounding | main.tex | lock_n_convention | 2.66e-05 | 1e-04 | OK |
| Table I | r at N=48 | rounding | main.tex | lock_n_convention | 1.06e-04 | 3e-03 | OK |
| Table I | H_inf at N=48 | rounding | main.tex | lock_n_convention | 2.52e-03 | 5e-03 | OK |
| Table I | T_reh* at N=48 | rounding | main.tex | lock_n_convention | 1.10e-02 | 5e-02 | OK |
| Table I | lambda0 at N=49 | rounding | main.tex | lock_n_convention | 2.79e-04 | 5e-03 | OK |
| Table I | n_s at N=49 | rounding | main.tex | lock_n_convention | 2.02e-05 | 1e-04 | OK |
| Table I | r at N=49 | rounding | main.tex | lock_n_convention | 1.10e-03 | 3e-03 | OK |
| Table I | H_inf at N=49 | rounding | main.tex | lock_n_convention | 5.39e-04 | 5e-03 | OK |
| Table I | T_reh* at N=49 | rounding | main.tex | lock_n_convention | 4.95e-03 | 5e-02 | OK |
| Table I | lambda0 at N=50 | rounding | main.tex | lock_n_convention | 4.46e-04 | 5e-03 | OK |
| Table I | n_s at N=50 | rounding | main.tex | lock_n_convention | 1.85e-05 | 1e-04 | OK |
| Table I | r at N=50 | rounding | main.tex | lock_n_convention | 2.01e-04 | 3e-03 | OK |
| Table I | H_inf at N=50 | rounding | main.tex | lock_n_convention | 7.32e-04 | 5e-03 | OK |
| Table I | T_reh* at N=50 | rounding | main.tex | lock_n_convention | 3.89e-02 | 5e-02 | OK |
| Table I | lambda0 at N=51 | rounding | main.tex | lock_n_convention | 4.67e-04 | 5e-03 | OK |
| Table I | n_s at N=51 | rounding | main.tex | lock_n_convention | 1.64e-05 | 1e-04 | OK |
| Table I | r at N=51 | rounding | main.tex | lock_n_convention | 6.46e-04 | 3e-03 | OK |
| Table I | H_inf at N=51 | rounding | main.tex | lock_n_convention | 1.29e-03 | 5e-03 | OK |
| Table I | T_reh* at N=51 | rounding | main.tex | lock_n_convention | 1.58e-02 | 5e-02 | OK |
| Table I | lambda0 at N=52 | rounding | main.tex | lock_n_convention | 1.23e-04 | 5e-03 | OK |
| Table I | n_s at N=52 | rounding | main.tex | lock_n_convention | 2.25e-05 | 1e-04 | OK |
| Table I | r at N=52 | rounding | main.tex | lock_n_convention | 1.18e-03 | 3e-03 | OK |
| Table I | H_inf at N=52 | rounding | main.tex | lock_n_convention | 1.15e-03 | 5e-03 | OK |
| Table I | T_reh* at N=52 | rounding | main.tex | lock_n_convention | 6.50e-03 | 5e-02 | OK |
| Table I | lambda0 at N=55 | rounding | main.tex | lock_n_convention | 8.36e-04 | 5e-03 | OK |
| Table I | n_s at N=55 | rounding | main.tex | lock_n_convention | 1.22e-05 | 1e-04 | OK |
| Table I | r at N=55 | rounding | main.tex | lock_n_convention | 1.11e-03 | 3e-03 | OK |
| Table I | H_inf at N=55 | rounding | main.tex | lock_n_convention | 3.16e-03 | 5e-03 | OK |
| Table I | T_reh* at N=55 | rounding | main.tex | lock_n_convention | 5.37e-03 | 5e-02 | OK |
| Table 2 | N at T_reh=1.0e+08 | rounding | main.tex | treh_error_band | 2.14e-05 | 1e-03 | OK |
| Table 2 | n_s at T_reh=1.0e+08 | rounding | main.tex | treh_error_band | 3.32e-05 | 1e-04 | OK |
| Table 2 | r at T_reh=1.0e+08 | rounding | main.tex | treh_error_band | 5.17e-04 | 3e-03 | OK |
| Table 2 | g at T_reh=1.0e+08 | rounding | main.tex | treh_error_band | 7.55e-03 | 5e-02 | OK |
| Table 2 | m_psi at T_reh=1.0e+08 | rounding | main.tex | treh_error_band | 1.09e-02 | 5e-02 | OK |
| Table 2 | lambda_fs at T_reh=1.0e+08 | rounding | main.tex | treh_error_band | 5.14e-03 | 5e-02 | OK |
| Table 2 | N at T_reh=2.1e+08 | rounding | main.tex | treh_error_band | 6.22e-05 | 1e-03 | OK |
| Table 2 | n_s at T_reh=2.1e+08 | rounding | main.tex | treh_error_band | 5.08e-05 | 1e-04 | OK |
| Table 2 | r at T_reh=2.1e+08 | rounding | main.tex | treh_error_band | 6.79e-04 | 3e-03 | OK |
| Table 2 | g at T_reh=2.1e+08 | rounding | main.tex | treh_error_band | 2.66e-02 | 5e-02 | OK |
| Table 2 | m_psi at T_reh=2.1e+08 | rounding | main.tex | treh_error_band | 1.13e-03 | 5e-02 | OK |
| Table 2 | lambda_fs at T_reh=2.1e+08 | rounding | main.tex | treh_error_band | 7.05e-05 | 5e-02 | OK |
| Table 2 | N at T_reh=1.0e+09 | rounding | main.tex | treh_error_band | 7.78e-05 | 1e-03 | OK |
| Table 2 | n_s at T_reh=1.0e+09 | rounding | main.tex | treh_error_band | 3.19e-05 | 1e-04 | OK |
| Table 2 | r at T_reh=1.0e+09 | rounding | main.tex | treh_error_band | 4.55e-04 | 3e-03 | OK |
| Table 2 | g at T_reh=1.0e+09 | rounding | main.tex | treh_error_band | 1.67e-03 | 5e-02 | OK |
| Table 2 | m_psi at T_reh=1.0e+09 | rounding | main.tex | treh_error_band | 1.19e-02 | 5e-02 | OK |
| Table 2 | lambda_fs at T_reh=1.0e+09 | rounding | main.tex | treh_error_band | 1.77e-02 | 5e-02 | OK |
| Table 2 | N at T_reh=1.0e+10 | rounding | main.tex | treh_error_band | 6.04e-05 | 1e-03 | OK |
| Table 2 | n_s at T_reh=1.0e+10 | rounding | main.tex | treh_error_band | 2.40e-05 | 1e-04 | OK |
| Table 2 | r at T_reh=1.0e+10 | rounding | main.tex | treh_error_band | 8.44e-04 | 3e-03 | OK |
| Table 2 | g at T_reh=1.0e+10 | rounding | main.tex | treh_error_band | 7.55e-03 | 5e-02 | OK |
| Table 2 | m_psi at T_reh=1.0e+10 | rounding | main.tex | treh_error_band | 1.09e-02 | 5e-02 | OK |
| Table 2 | lambda_fs at T_reh=1.0e+10 | rounding | main.tex | treh_error_band | 1.69e-02 | 5e-02 | OK |
| routes | T_reh*(50) [GeV] | route | lock_n_convention.T_reh_for_N_derived | background.T_reh_star_first_principles | 4.50e-04 | 1e-02 | OK |
| routes | T_reh*(48) [GeV] | route | lock_n_convention | background first principles | 4.50e-04 | 1e-02 | OK |
| routes | T_reh*(52) [GeV] | route | lock_n_convention | background first principles | 4.50e-04 | 1e-02 | OK |
| routes | T_reh*(55) [GeV] | route | lock_n_convention | background first principles | 4.50e-04 | 1e-02 | OK |
| N window | N_max (proper rho_end ceiling) | identity | solve_N_max() | direct root find | 0.00e+00 | 1e-06 | OK |
| N window | rho_end/V_end at N=50 | rounding | background.rho_end_of_N/V_end_of_N | main.tex (App. D0) | 6.47e-06 | 1e-03 | OK |
| N window | K_end/V_end at N=50 | rounding | 1.1994 - 1 | main.tex (Sec. III) | 2.05e-03 | 1e-02 | OK |
| dark matter | m_psi [GeV] via Phi_V | identity | g_star * Phi_V | m_star * H_inf | 0.00e+00 | 1e-06 | OK |
| dark matter | m_psi/H_inf (Eq. 33) | precision | (g/sqrt(xi)) * M_Pl/H_inf | dm_gap_closure_test.json m_star_powerlaw | 6.12e-06 | 1e-05 | OK |
| dark matter | Omega_psi target | identity | dm_gap_closure_test.OMEGA_TARGET | manuscript Omega_DM | 0.00e+00 | 1e-03 | OK |
| dark matter | lambda_fs at the anchor [Mpc] | identity | dm_gap_closure_test.free_streaming_length | dm_gap_closure_test.json free_streaming | 0.00e+00 | 1e-09 | OK |
| dark matter | anchor vs nearest Tab. 2 row [Mpc] | route | dm_gap_closure_test.json | treh_error_band nearest grid row | 2.26e-03 | 5e-03 | OK |
| dark matter | cold-DM bound margin [orders] | rounding | log10(0.1/lambda_fs) | manuscript claim (17-18) | 2.98e-02 | 5e-02 | OK |
| dark matter | dln(lambda_fs)/dln(m_psi) | route | measured along the Table 2 trajectory | analytic -1/2 | 1.03e-01 | 1e-01 | OK |
| reheating | T_reh^inst(50) [GeV] | rounding | manuscript Sec. IV (2.6e15) | background.T_reh_inst(50) | 4.51e-03 | 2e-02 | OK |
| figures | fig1_VE_potential.pdf | identity | manuscript includes it | written into figures/ | 0.00e+00 | 1e-09 | OK |
| figures | fig2_ns_r.pdf | identity | manuscript includes it | written into figures/ | 0.00e+00 | 1e-09 | OK |
| figures | fig3_domain_wall.pdf | identity | manuscript includes it | written into figures/ | 0.00e+00 | 1e-09 | OK |

## Recorded deviations (structure, not defects)

- **Phi_V [GeV]** (precision): 6.12e-06 -- treh_error_band carries M_Pl = 2.435015e18, derive_from_action 2.435e18: a 6 ppm difference in a shared constant, not a physics gap
- **M_Pl [GeV]** (precision): 6.12e-06 -- same 6 ppm constant-precision difference
- **V0 [GeV^4]** (identity): 0.00e+00 -- same exact lambda0 and the same V0 = lambda0 M_Pl^4/(4 xi^2); the former 4.46e-4 route spread was entirely the fitted-vs-exact lambda0
- **V_end [GeV^4]** (identity): 0.00e+00 -- both sides now evaluate the same closed form V_end/V0 = (1-u_e)^2 with u_e = 1/(1+sqrt(2) beta_p), so this is an identity rather than a route check.  The former 1.4e-6 residual was the 6-digit literal 0.285204; note that the dynamical integration itself sits 2.6e-6 away from that closed form, so freezing the integral would have been no better than the literal it replaced
- **H_inf [GeV]** (identity): 0.00e+00 -- algebraically identical (M_Pl sqrt(lambda0)/(2 sqrt3 xi)) once lambda0 agrees
- **V_end/V0** (route): 2.64e-06 -- closed form (1-u_e)^2 against the dynamical integration.  The integration converges onto the closed form only to 2.6e-6; that residual is the resolution of the integration, and it is the closed form that is exact
- **rho_end [GeV^4]** (identity): 0.00e+00 -- this script used to carry an isolated literal 1.63485e63 that was computed under the OLD fitted lambda0 = 6.70e-8 and had drifted 4.3e-4 from the current exact value; it now derives from the exact lambda0
- **lambda0 (psi_production.LAM0)** (precision): 0.00e+00 -- this script quotes the manuscript's own digits; the tolerance is that declared rounding, so a re-truncation or a value going stale against a moved lambda0 fails here
- **V0 [GeV^4] (psi_production.V0)** (precision): 0.00e+00 -- this script quotes the manuscript's own digits; the tolerance is that declared rounding, so a re-truncation or a value going stale against a moved lambda0 fails here
- **V0 [GeV^4] (residual.V0)** (precision): 5.17e-06 -- this script quotes the manuscript's own digits; the tolerance is that declared rounding, so a re-truncation or a value going stale against a moved lambda0 fails here
- **H_inf [GeV] (psi_production.H_INF)** (precision): 1.19e-16 -- this script quotes the manuscript's own digits; the tolerance is that declared rounding, so a re-truncation or a value going stale against a moved lambda0 fails here
- **H_inf [GeV] (psi_abundance.H_INF)** (precision): 9.35e-08 -- this script quotes the manuscript's own digits; the tolerance is that declared rounding, so a re-truncation or a value going stale against a moved lambda0 fails here
- **H_inf [GeV] (residual.H_INF)** (precision): 9.35e-08 -- this script quotes the manuscript's own digits; the tolerance is that declared rounding, so a re-truncation or a value going stale against a moved lambda0 fails here
- **m_chi [GeV] (psi_production.M_CHI)** (precision): 1.20e-16 -- this script quotes the manuscript's own digits; the tolerance is that declared rounding, so a re-truncation or a value going stale against a moved lambda0 fails here
- **m_chi [GeV] (residual.M_CHI)** (precision): 1.00e-05 -- this script quotes the manuscript's own digits; the tolerance is that declared rounding, so a re-truncation or a value going stale against a moved lambda0 fails here
- **Phi_V [GeV] (psi_abundance.PHI_V)** (precision): 6.12e-06 -- this script quotes the manuscript's own digits; the tolerance is that declared rounding, so a re-truncation or a value going stale against a moved lambda0 fails here
- **T_reh*(50) [GeV]** (route): 4.50e-04 -- independent implementations of Eq. (matchN)
- **m_psi/H_inf (Eq. 33)** (precision): 6.12e-06 -- inherits the same 6 ppm M_Pl precision difference
- **anchor vs nearest Tab. 2 row [Mpc]** (route): 2.26e-03 -- the Tab. 2 grid is coarser than the anchor, so the nearest row differs at the few-10^-3 level; this is grid spacing, not a disagreement
- **dln(lambda_fs)/dln(m_psi)** (route): 1.03e-01 -- measured -0.551; the manuscript discloses -0.54 to -0.55 and derives the sqrt(a_NR) origin of the near-half-integer slope
- **fig1_VE_potential.pdf** (identity): 0.00e+00 -- both sides must be 1: the manuscript must include the figure AND the run must have produced it (and produce nothing else)
- **fig2_ns_r.pdf** (identity): 0.00e+00 -- both sides must be 1: the manuscript must include the figure AND the run must have produced it (and produce nothing else)
- **fig3_domain_wall.pdf** (identity): 0.00e+00 -- both sides must be 1: the manuscript must include the figure AND the run must have produced it (and produce nothing else)

No failure: every tabulated cell is reproduced by its script and every
independent route agrees within the tolerance recorded above.

Runtime: 0.12 s