# Residual quintessence recheck: condensate Boltzmann integration and the three $\Delta w$ terms (P0 backfill #4)

Target: `main.tex` Sec. VI ($\Delta w\leq10^{-10}$, Ricci, quantum,
$\leq0.39$ and "exponentially negligible") and App. D5a-c (term-by-term derivation).

## 1. Input constants

$\rho_c=3.6767e-47$ GeV$^4$, $V_c=\Omega_\Lambda\rho_c=2.5112e-47$ GeV$^4$
(paper Sec. VI uses $2.7\times10^{-47}$, corresponding to $H_0\simeq70$ km/s/Mpc),
$\rho_{\rm end}=1.6342e+63$ GeV$^4$, $\rho_{\rm pulse}=3.8063e+50$ GeV$^4$,
$\Omega_{\rm DM}/\Omega_\Lambda=0.3880$.
Integration range $N\in[0,70.61]$ (inferred from $(a_{\rm end}/a_0)^3=1.0204\times10^{-92}$).

## 2. Independent recomputation of the three $\Delta w$ terms

| Term | Paper value | Recomputed | Verdict |
|---|---|---|---|
| $\Delta w_{\rm Ricci}=(H_0/m_\chi)^2$ | $2\times10^{-111}$ | $1.9529e-111$ | [OK] |
| $\Delta w_{\rm quant}=H_0^4/V_c$ | $2\times10^{-121}$ | $1.7014e-121$ | [OK] (ratio 1.18) |
| (if the paper Sec. VI value $V_c=2.7\times10^{-47}$ is used) | -- | $1.5824e-121$ | same conclusion |

**Conclusion**: the recomputed $H_0^4/V_c = 1.70e-121$ and the paper value $2\times10^{-121}$ agree to within the rounding of the printed value (ratio 1.18).
The direction is **conservative** (the true value is even smaller), so the conclusion is unaffected.
The earlier draft's $10^{-118}$ was corrected to $\lesssim2\times10^{-121}$ in both Sec. VI and App. D5b during revision.

## 3. Condensate residual: exact two-fluid integration

Integrating $dY/dN=-(\Gamma/H)Y$ ($Y=\rho_{{\rm cond}}a^3$) and $dR/dN=+(\Gamma/H)Ya$
($R=\rho_{{\rm rad}}a^4$), with an exponential integrator for the decay term (the late-time $\Gamma/H$ reaches $10^{{30}}$).

| $T_{{\rm reh}}$ input [GeV] | $\Gamma$ [GeV] | $T_{{\rm reh}}$ recomputed | $\rho_{{\rm cond}}(a_0)$ | $\rho_{{\rm cond}}(a_0)/V_c$ |
|---|---|---|---|---|
| 1e-02 | 4.8076e-22 | 1.1805e-02 | 0.0000e+00 | 0.0000e+00 |
| 1e+00 | 4.8076e-18 | 1.1804e+00 | 0.0000e+00 | 0.0000e+00 |
| 1e+03 | 4.8076e-12 | 1.1801e+03 | 0.0000e+00 | 0.0000e+00 |
| 1e+06 | 4.8076e-06 | 1.1799e+06 | 0.0000e+00 | 0.0000e+00 |
| 1e+09 | 4.8076e+00 | 1.1797e+09 | 0.0000e+00 | 0.0000e+00 |
| 1e+12 | 4.8076e+06 | 1.1795e+12 | 0.0000e+00 | 0.0000e+00 |
| 1e+15 | 4.8076e+12 | 1.1062e+15 | 0.0000e+00 | 0.0000e+00 |

**Control: absolutely stable condensate ($\Gamma=0$)**

| Case | $T_{{\rm reh}}$ | $\rho_{{\rm cond}}(a_0)$ | $\rho_{{\rm cond}}(a_0)/V_c$ | Overclosed? |
|---|---|---|---|---|
| $\Gamma=0$, no initial radiation | nan | 1.6470e-29 | 6.5587e+17 | **YES** |
| $\Gamma=0$, with the gravitational pulse | nan | 1.6470e-29 | 6.5587e+17 | **YES** |

### Verdict

1. **For any $\Gamma\neq0$ the residual is negligible**: in the table, from $T_{{\rm reh}}=10^{{-2}}$ to $10^{{15}}$ GeV
$\rho_{{\rm cond}}(a_0)/V_c$ is 0 throughout (underflow). The reason is the decay-completeness criterion:
   - $T_{\rm reh}=1e-02$ GeV $\Rightarrow \Gamma=4.808e-22$ GeV $=7.304e+02$ s$^{-1}$, $\Gamma t_0=3.177e+20\gg1$.
   - $T_{\rm reh}=1e+00$ GeV $\Rightarrow \Gamma=4.808e-18$ GeV $=7.304e+06$ s$^{-1}$, $\Gamma t_0=3.177e+24\gg1$.
   - $T_{\rm reh}=1e+09$ GeV $\Rightarrow \Gamma=4.808e+00$ GeV $=7.304e+24$ s$^{-1}$, $\Gamma t_0=3.177e+42\gg1$.
2. **But the paper Sec. VI statement "the BBN floor gives $\leq0.39$" is a constraint, not a recomputation result**:
   the recomputed residual of the absolutely stable condensate ($\Gamma=0$) is row 2/3 of the table above,
   larger than $\Omega_{\rm DM}/\Omega_\Lambda=0.388$ by **$\sim10^{18}$ times** ($=1.69e+18$).
   I.e. $0.39$ is the **requirement** that "the condensate must not exceed the dark-matter budget", while a truly stable
   condensate would **violate** it. It is satisfied only because the condensate decays ($\Gamma t_0\gg1$); the paper says this
   in the second half of the sentence, but the first half reads as if "$0.39$ were derived from the constraint". Suggested rewording:
   "An absolutely stable condensate would overclose the universe by $\sim10^{18}$; since $\Gamma t_0\gg1$ (for any $T_{\rm reh}\gtrsim10^{-2}$ GeV),
   the residual at $a_0$ is exactly zero."

3. The paper Sec. VI bound $\Delta w\leq10^{-10}$ ($T_{\rm reh}\geq1$ GeV) **holds**,
   and is in reality far stronger than that bound (the actual value is 0).

## 4. [NEW, P0-level] The pulse channel **cannot** reheat

Paper Sec. IV states: "This radiation redshifts as $a^{-4}$ during matter-domination; 
the ratio $\rho_{\rm rad}/\rho_\chi\propto a^{-1}$ **grows** until 
$\rho_{\rm rad}\sim\rho_\chi$ at $a_{\rm reh}/a_{\rm end}\sim10^{13}$".

**The scaling sign is wrong.** During condensate domination ($w=0$, $\rho_{\rm cond}\propto a^{-3}$),
radiation dilutes faster, as $a^{-4}$, hence

$$\frac{\rho_{\rm rad}}{\rho_{\rm cond}}=\frac{R/a^4}{Y/a^3}=\frac{R}{Y}\frac1a\propto a^{-1}\quad\text{(decaying, not growing)}.$$

Numerical check: $d\ln(\rho_{\rm rad}/\rho_{\rm cond})/dN=-1.0000$ (analytic value $-1$).

| $N$ | $a/a_{\rm end}$ | $\rho_{\rm rad}/\rho_{\rm cond}$ |
|---|---|---|
| 0.0 | 1.000e+00 | 2.3292e-13 |
| 4.0 | 5.460e+01 | 4.2661e-15 |
| 8.0 | 2.981e+03 | 7.8136e-17 |
| 12.0 | 1.628e+05 | 1.4311e-18 |
| 16.0 | 8.886e+06 | 2.6212e-20 |
| 20.0 | 4.852e+08 | 4.8008e-22 |

Consequence: **with the gravitational pulse alone, radiation never catches up with the condensate**; the universe stays matter-dominated,
and no radiation-dominated era begins. The "$T_{{\rm reh}}\sim4\times10^5$ GeV" the paper infers using the wrong scaling is therefore invalid:
with the correct scaling, today ($a_0/a_{\rm end}=4.610e+30$) the radiation temperature is only $T_0=3.935e-19$ GeV $=3.935e-10$ eV,
i.e. the universe would be almost empty.
**Conclusion: pulse channel (i) is not a reheating channel**; reheating must be provided by the true decay of the condensate (iv).
Paper Sec. IV's "In isolation this pulse would reheat the universe to $T_{\rm reh}\sim4\times10^5$ GeV" and the corresponding paragraph must be rewritten.
(This also makes the Sec. IV sentence "The parametric estimate below accordingly combines channels (i) and (iv)"
 unnecessary -- (i) contributes nothing to $T_{\rm reh}$.)

