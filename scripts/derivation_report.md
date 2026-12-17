# Independent derivation report from the action

Script: `scripts/derive_from_action.py` (no paper formulas presupposed; only the action structure and observational inputs)

## 0. Inputs and definitions

- Reduced Planck mass M_Pl = 2.4350e+18 GeV
- Planck 2018: A_s=2.1e-09, n_s=0.9649+/-0.0042
- H0 = 1.4377e-42 GeV (converted from 67.4 km/s/Mpc)
- T_CMB = 2.3487e-13 GeV
- Vacuum definition: Phi0 = M_Pl/sqrt(xi) (from the V_J extremum, consistent with M_Pl^2=xi Phi0^2)

## A. Conformal transformation -> Einstein frame (key derivation steps)

From Omega^2 = xi Phi^2/M_Pl^2 we get **Omega = Phi/Phi0** (an identity, not an assumption).
The kinetic-term combination coefficient is M_Pl^2(3+1/(2xi)), hence
**dchi/domega = M_Pl sqrt(6+1/xi) == M_Pl beta_o**, **x == 2 omega = beta_p chi/M_Pl**, beta_p=2/beta_o.

V_E = V_J/Omega^4 = **(lambda0 M_Pl^4/(4 xi^2)) (1-e^{-2 omega})^2 + Vc e^{-4 omega}**

The paper writes beta=2/sqrt(6+1/xi), identical to the beta_p above; r=16 eps in the attractor limit gives 8/(beta_p^2 N^2)=2(6+1/xi)/N^2. **The formula structure is supported by the derivation.**

## B. Exact slow roll and lambda0 normalization (solved at fixed N)

For V=V0(1-e^{-x})^2:
- eps = 2 beta_p^2 e^{-2x}/(1-e^{-x})^2
- eta = 2 beta_p^2 e^{-x}(2e^{-x}-1)/(1-e^{-x})^2
- N(x) = [e^x - x - (e^{x_end}-x_end)]/(2 beta_p^2); x_end from eps=1: u=1/(1+sqrt(2) beta_p)
- A_s = V(x_*)/(24 pi^2 M_Pl^4 eps_*); at fixed N it is linear in lambda0, so lambda0 can be inverted

| xi | N | lambda0(exact As) | ns(PS) | r(PS) | ns(attractor) | r(attractor) | ns-Planck [sigma] |
|---|---|---|---|---|---|---|---|
| 1.0 | 48 | 6.6869e-10 | 0.9602 | 0.00520 | 0.9621 | 0.00503 | -1.13 |
| 1.0 | 50 | 6.1843e-10 | 0.9617 | 0.00482 | 0.9635 | 0.00466 | -0.76 |
| 1.0 | 55 | 5.1515e-10 | 0.9651 | 0.00402 | 0.9666 | 0.00391 | +0.05 |
| 5.0 | 48 | 1.4942e-08 | 0.9600 | 0.00466 | 0.9618 | 0.00453 | -1.16 |
| 5.0 | 50 | 1.3816e-08 | 0.9616 | 0.00432 | 0.9632 | 0.00420 | -0.79 |
| 5.0 | 55 | 1.1503e-08 | 0.9650 | 0.00360 | 0.9663 | 0.00351 | +0.02 |
| 11.1 | 48 | 7.2430e-08 | 0.9600 | 0.00459 | 0.9617 | 0.00446 | -1.16 |
| 11.1 | 50 | 6.6970e-08 | 0.9616 | 0.00425 | 0.9632 | 0.00413 | -0.79 |
| 11.1 | 55 | 5.5753e-08 | 0.9650 | 0.00355 | 0.9663 | 0.00346 | +0.02 |
| 20.0 | 48 | 2.3371e-07 | 0.9600 | 0.00456 | 0.9617 | 0.00443 | -1.16 |
| 20.0 | 50 | 2.1609e-07 | 0.9616 | 0.00422 | 0.9632 | 0.00411 | -0.79 |
| 20.0 | 55 | 1.7989e-07 | 0.9650 | 0.00352 | 0.9663 | 0.00344 | +0.02 |
| 50.0 | 48 | 1.4539e-06 | 0.9600 | 0.00454 | 0.9617 | 0.00441 | -1.16 |
| 50.0 | 50 | 1.3443e-06 | 0.9616 | 0.00420 | 0.9631 | 0.00409 | -0.79 |
| 50.0 | 55 | 1.1191e-06 | 0.9650 | 0.00351 | 0.9663 | 0.00342 | +0.02 |
| 100.0 | 48 | 5.8068e-06 | 0.9600 | 0.00454 | 0.9617 | 0.00441 | -1.16 |
| 100.0 | 50 | 5.3689e-06 | 0.9616 | 0.00420 | 0.9631 | 0.00408 | -0.79 |
| 100.0 | 55 | 4.4695e-06 | 0.9650 | 0.00350 | 0.9663 | 0.00342 | +0.02 |

**PS vs attractor approximation:** at the same x_* the two should be close; if r_ps and r_attr differ by more than a few %, the N~e^x/(2beta^2) approximation is biased at that N.

- Example xi=11.1, N=50: |r_ps-r_attr|/r_attr=2.86%, |ns_ps-ns_attr|=0.0016, lambda0=6.6970e-08

- **xi=11.1, N=50 exact inversion gives lambda0 = 6.6970e-08** (the paper's Table I uses this same locked-N inversion and is therefore exact by construction; the legacy draft value 6.78e-8 and the large-field analytic formula ~7.5e-8 are both superseded)
- At the same point: H_inf ~ sqrt(V0/(3 M_Pl^2)) follows from V0=4.7772e+63
- H_inf=1.6388e+13 GeV, U^{1/4}=8.3137e+15 GeV, m_chi(from V_E''(0))=3.2533e+13 GeV

## C. N(T_reh): matching from the expansion history (not plugging into a paper formula)

Inputs: k=0.05 Mpc^{-1}, Omega_m=0.315, Omega_r=9e-5, g*=106.75, a_eq=Omega_r/Omega_m.
Chain: a_*=k/H_* -> a_end=a_reh (rho_reh/rho_end)^{1/3} -> a_reh=a_eq (rho_eq/rho_reh)^{1/4} -> N=ln(a_end/a_*).

### Target N=50, xi=11.1

- lambda0(exact As)=6.6970e-08, V_*=4.6442e+63, V_end=1.3625e+63
- **T_reh ~ 1.0588e+08 GeV makes the derived N equal to 50**

| T_reh [GeV] | N_derived | Note |
|---|---|---|
| 4.00e+05 | 48.14 | in [48,55] |
| 1.00e+06 | 48.45 | in [48,55] |
| 1.00e+09 | 50.75 | in [48,55] |
| 1.00e+12 | 53.05 | in [48,55] |
| 6.00e+15 | 55.95 | outside window |

### Derived N for different xi at fixed T_reh=1e9 GeV (N_target only fixes lambda0)

| xi | N_target | lambda0 | N_derived(T=1e9) | r(PS) | ns(PS) |
|---|---|---|---|---|---|
| 1.0 | 50 | 6.184e-10 | 50.79 | 0.00482 | 0.9617 |
| 5.0 | 50 | 1.382e-08 | 50.75 | 0.00432 | 0.9616 |
| 11.1 | 50 | 6.697e-08 | 50.75 | 0.00425 | 0.9616 |
| 20.0 | 50 | 2.161e-07 | 50.75 | 0.00422 | 0.9616 |
| 50.0 | 50 | 1.344e-06 | 50.75 | 0.00420 | 0.9616 |
| 100.0 | 50 | 5.369e-06 | 50.74 | 0.00420 | 0.9616 |

**Derived conclusion (C):** the N-T_reh relation depends on the matching inputs (k, g*, Omega, and the reheating equation of state).
If the derived N(T) disagrees with Eq.(18) of the paper or with the "50+(1/4)ln" rule, then that paper formula **cannot** be treated as the unique truth, only as an approximation under a particular convention; the derived value and its uncertainty should be reported.

## D. Late-time dark energy: verdict from the equations of motion

Expanding V_E about the minimum: m_chi^2 = 8 V0/(M_Pl^2 beta_o^2) = 2 lambda0 M_Pl^2/(xi^2 beta_o^2)
- lambda0=6.6970e-08 => m_chi=3.2533e+13 GeV
- H0=1.4377e-42 GeV, m_chi/H0=2.2628e+55
- Damping time ~ 2.023e-38 s
- Oscillation in the quadratic potential: virial => w_osc=0.0 (matter-like), kinetic energy redshifts as a^{-6}
- Constant term Vc: w=-1.0, independent of the chi evolution
- Is slow-roll quintessence viable today? m_chi <=~ 10 H0 ? **False**

**Derived conclusion (D):** for this action and the lambda0 fixed by A_s,
the field cannot slow-roll today with w~-0.987; DE can only come from **the constant Vc** (or new degrees of freedom beyond this framework).
This is not presupposed; it follows directly from m/H0 and the KG equation.

## E. Dark matter: parametric scaling only, no presupposed success

- Phi0(xi=11.1)=7.3087e+17 GeV, H_inf=1.6388e+13 GeV
- Conformal identity => in the Einstein frame m_psi=g Phi0 is **independent of chi**, and the tree-level chi-psi-psi vertex = 0 (supported by the derivation)
- Gravitational production: n_psi ~ H_inf^3 exp(-pi m_psi/H_inf) (standard heavy-field estimate; the O(1) coefficient is not pinned down from first principles)
- Dilution: (a_end/a0)^3 under w=0 reheating is **propto T_reh** (derived), so Omega is linear in T_reh and exponentially sensitive to m_psi

| g | m_psi | m_psi/H_inf | Omega_rel(T=1e9, unnormalized) | Omega_rel(T=4e5) |
|---|---|---|---|---|
| 1.00e-05 | 7.309e+12 | 0.446 | 0.9690 | 3.8759e-04 |
| 2.30e-05 | 1.681e+13 | 1.026 | 0.3606 | 1.4424e-04 |
| 1.00e-04 | 7.309e+13 | 4.460 | 0.0000 | 1.2944e-08 |

**Derived conclusion (E):** the mechanism mathematically allows tuning to the observed abundance near m_psi~H_inf and T_reh~1e9;
the low-T_reh channel is insufficient. A unique g or Omega=0.12 is **not** obtained from first principles.
If stabilization appeals to a Z2^psi gauge symmetry, that remains an **additional UV assumption**, and the derivation chain branches here.

## F. Overall verdict without presuppositions

| Question | What follows from the action + observational inputs |
|---|---|
| Is the Einstein frame Starobinsky-like | **yes** (derived) |
| Functional forms of r, n_s | **yes**, and exact slow roll can be computed |
| lambda0 | **depends on N and xi**; at N=50, xi=11.1 the exact value is ~6.7e-8 |
| N and T_reh | **depends on the cosmological matching inputs**; the derived N(T) must be reported rather than a single dogmatic formula |
| Can the same field be today's DE | **no** (m/H0 and the KG equation) |
| DE from Vc | **yes** (the constant term); its value still needs observational calibration |
| DM | **conditional**; the vanishing vertex is supported by the conformal identity; the abundance is not fully computed from first principles |
| Single field unifying inflation+DM+DE | **fails for the DE part**; inflation + conditional DM stands |

Report file: scripts/derivation_report.md

[independent derivation complete]