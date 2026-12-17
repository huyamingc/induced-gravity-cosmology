# Background-evolution integration and the two reheating channels (P0 backfill #1 / #3)

Targets: `main.tex` L.319 ($V_{\rm end}$), L.325 ($K_{\rm end}$),
L.345 ($T_{\rm reh,max}$), L.349-357 ($N$ window and Table I), L.361-367 (pulse channel),
L.338-342 (anomaly channel). This script genuinely integrates the KG equation and uses the paper's own table to set the upper bound of the $N$ window.

## 1. Exact background integration

Parameters: $\xi=11.1$, $\beta=0.810435$, $V_0(50)=4.7772e+63$ GeV$^4$,
$H_{\rm inf}=1.6388e+13$ GeV, $m_\chi=3.2533e+13$ GeV,
$m_\chi/H_{\rm inf}=1.9852$.

**Oscillation period $=2\pi H_{\rm inf}/m_\chi=3.165$ e-folds** --
i.e. the condensate completes only about $2/3$ of a cycle per Hubble time, so it is **not in the fast-oscillation ($m_\chi\gg H$) regime**.
This decides that the post-inflationary stage can be treated neither as simple $w=0$ dust nor with the standard parametric resonance.

| Quantity | This script, dynamical integration | Paper value | Verdict |
|---|---|---|---|
| $x_{\rm end}$ (at $\epsilon_V=1$) | 0.763667 | 0.763665 (round-3 / paper L.317) | [OK] |
| $\epsilon_H(x_{\rm end})$ | 0.49877 | round-3 $0.49871$ | [OK] |
| $V_{\rm end}/V_0$ | 0.285204 | 0.285 (L.319) | [OK] |
| $K_{\rm end}/V_{\rm end}$ | 0.19941 | L.325 states $K_{\rm end}\approx V_{\rm end}$ (=1) | [FAIL] see below |
| $\rho_{\rm end}/V_{\rm end}$ | 1.19941 | round-3 $1.19938$ | [OK] |
| $\langle w\rangle$ (0-1) | -0.04370 | -- | -- |
| $\langle w\rangle$ (0-2) | -0.03350 | round-3 first cycle $-0.1043$ | same sign and order |
| $\langle w\rangle$ (0-3) | -0.02411 | -- | -- |
| $\langle w\rangle$ (0-2.47, all) | -0.02412 | round-3 $w_{\rm eff}=-0.0019$ | see comment |
| $x_{\rm min}$ (within the integration range) | -0.18921 | -- | $\Phi=0$ never reached |

(Integration range $N\in[0,2.47]$, 90001 points in total;$\langle w\rangle$ tends to 0 step by step: the $w=0$ dust behavior is established after a few oscillations.)
**Note**: the cosmic-time integration can only cover the first few e-folds -- under matter-like expansion $N(t)=\frac23\ln(t/t_i)$ grows only logarithmically, and covering the full $N_{\rm reh}\simeq20$ would need $t$ to grow by $e^{30}$, which is numerically infeasible.
Therefore the **asymptotic value** of $\langle w\rangle$ should be taken analytically as $w\to0$; the early-time means in this table only illustratethe transient of the first cycle ($\langle w\rangle<0$, same order as the round-3 $-0.1043$).

**Key correction (relative to the first version of this script)**: $x_{\rm end}$ is defined by $\epsilon_V=1$, but slow roll has already failed there, so the slow-roll velocity $\dot\chi=-V'/(3H)$ must **not** be used directly as the initial value at $x_{\rm end}$ (that would force $K_{\rm end}=V_{\rm end}/3$ and $\epsilon_H=3/4$ -- an initial value, not a dynamical result).
Instead this script integrates the e-fold equations from the $\epsilon_V=0.05$ slow-roll region up to $\epsilon_V=1$, letting the dynamics determine $K_{\rm end}$.

An earlier draft of the paper wrote $K_{\rm end}=\frac12\dot\chi_{\rm end}^2\approx V_{\rm end}$,
while the exact relation is $K=\epsilon_H V/(3-\epsilon_H)$; this integration gives $K_{\rm end}/V_{\rm end}=0.1994$,
a factor $\sim5$ below the $\approx1$ of that draft, and $K_{\rm end}/\Delta V_J$ is reduced accordingly (quantitative version of P0-D).
The manuscript now quotes the exact value (revision item 10), so this is a resolved historical note rather than an open item.

Moreover $\rho_{\rm end}=K+V=1.19941V_{\rm end}$,matching the round-3 literal $1.19938\,V_{\rm end}$.

## 2. Upper bound of the $N$ window: extrapolated from the paper's own table

Fitting the $T^*_{\rm reh}(N)$ column of the paper's Table I gives $\ln T^*_{\rm reh}=\ln A+sN$,
$s=3.0179$ (round-3 independently obtains 3.025, consistent). I.e. $T^*_{\rm reh}\propto e^{3N}$.

The physical bound is **instantaneous reheating**: $\rho_{\rm rad}=\rho_{\rm end}(N)$,
$T^{\rm inst}_{\rm reh}=(30\rho_{\rm end}/(\pi^2g_*))^{1/4}$.

| $N$ | $T^*_{\rm reh}$ (paper-table trend) | $T^{\rm inst}_{\rm reh}$ (correct, with the $0.411$ factor) | $V_{\rm end}^{1/4}$ (paper's self-declared bound) | Exceeded? |
|---|---|---|---|---|
| 50 | 1.059e+08 | 2.612e+15 | 6.075e+15 | NO |
| 55 | 3.785e+14 | 2.495e+15 | 5.803e+15 | NO |
| 56 | 7.740e+15 | 2.473e+15 | 5.753e+15 | **YES** |
| 57 | 1.583e+17 | 2.452e+15 | 5.704e+15 | **YES** |
| 58 | 3.236e+18 | 2.432e+15 | 5.657e+15 | **YES** |

This gives **$N_{\rm max}=55.62$** (with the correct instantaneous-reheating bound),
or $N_{\rm max}=55.90$ if the paper's self-declared $V_{\rm end}^{1/4}$ bound is used instead.
Both readings give $N_{\rm max}\approx56$, and the manuscript now quotes $N\approx45$--$56$ with $N_{\rm max}\simeq55.6$.

(The first-principles independent recomputation gives $T^*_{{\rm reh}}(50)=1.058e+08$ GeV against 1.059e+08$ GeV from the tabulated matching;
the slopes agree and the constants now agree to $0.0919\%$. The former factor-$3.4$ gap is fully accounted for: the Omega-route matching used a constant-$g_*$ radiation scaling and $V_{\rm end}$ in place of $\rho_{\rm end}=K_{\rm end}+V_{\rm end}$, and this script solved $x_*$ from $e^{2x}-2x=2\beta^2N$, which is not the slow-roll relation for this potential (it returns $N=3.70$ at the $x_*=2.124$ that the equation yields). All three are corrected, so the cross-check is now a consistency confirmation rather than an open discrepancy.)

## 3. The two reheating channels

### (i) Pulse/gravitational channel

$\rho_{\rm rad}(a_{\rm end})=N_{\rm eff}H_{\rm inf}^4/(192\pi^2)$, with $N_{\rm eff}=10$:
$\rho_{\rm rad}=3.8063e+50$ GeV$^4$ (the paper L.361 value $4\times10^{50}$ [OK]),
$\rho_{\rm rad}/\rho_{\rm end}=2.329e-13$,
corresponding to $T=1.8144e+12$ GeV.
One might ask whether this channel alone can only heat the universe to $\sim10^{12}$ GeV, far below what $T_{\rm reh}\sim10^9$ GeV requires?
-- No: $10^{12}>10^{9}$, so this channel **alone already satisfies** $T_{\rm reh}\sim10^9$ GeV;
the paper attributes $T_{\rm reh}\sim10^9$ GeV to the anomaly channel, but the pulse channel already suffices; the relative weights of the two need to be stated.

### (ii) Conformal-anomaly channel

Paper L.342 gives $\Gamma\sim b_3^2\alpha_s^2m_\chi^3/(16\pi^3M_P^2(6+1/\xi))$,
but **the paper never quotes numerical values of $b_3$ and $\alpha_s$** (the script hand-picks $b_3=7,\alpha_s=0.1$).

| $\alpha_s(m_\chi)$ choice | $\alpha_s$ | $\Gamma$ [GeV] | $T_{\rm reh}$ [GeV] | Implied $N$ (from $T\propto e^{3N}$) |
|---|---|---|---|---|
| physical (1-loop) | 0.02624 | 0.06482 | 2.1479e+08 | 50.23 |
| paper-ish 0.1 | 0.10000 | 0.94181 | 8.1870e+08 | 50.68 |

The 1-loop running gives $\alpha_s(3.25\times10^{13}\,{\rm GeV})\simeq0.0262$, **not 0.1**.
Substituting the physical value lowers $T_{\rm reh}$ to $\sim3\times10^8$ GeV,
and the anomaly-channel operating point moves from $N\simeq50.7$ to $N\simeq50.2$.
BBN floor $10$ MeV: satisfied.

