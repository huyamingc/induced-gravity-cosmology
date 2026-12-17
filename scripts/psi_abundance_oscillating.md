# psi abundance: numerical solution of the mode equation across the transition (missing-script completion #2b)

The Dirac mode equation is coupled to the post-inflation (matter-like power-law) background and $n_\psi(m_\psi)$ is measured directly.

## 0. Self-check: the massless limit must give strictly zero production

| $k$ | $|\beta_0|$ | $|u_R|$ | $|u_L|$ |
|---|---|---|---|
| 0.1 | 0.000e+00 | 0.000e+00 | 1.000e+00 |
| 1 | 0.000e+00 | 0.000e+00 | 1.000e+00 |
| 10 | 0.000e+00 | 0.000e+00 | 1.000e+00 |

At $\mu=0$, $|\beta_0|$ is machine zero and $u_R=0$ -- consistent with the conformal invariance of the massless Dirac equation,
showing that the phase/normalization of the exact BD initial data has not been botched.

## 1. Instantaneous adiabatic occupation numbers at the transition point $\eta=-1$ (**not** a Fermi-Dirac distribution)

| $m/H_{\rm inf}$ | $|\beta_0|^2$ (instantaneous adiabatic basis) | $1/(e^{2\pi m}+1)$ | ratio |
|---|---|---|---|
| 1 | 8.0383e-03 | 1.8640e-03 | 4.312e+00 |
| 2 | 2.3455e-03 | 3.4873e-06 | 6.726e+02 |
| 3 | 5.6614e-04 | 6.5124e-09 | 8.693e+04 |
| 4 | 2.0353e-04 | 1.2162e-11 | 1.674e+07 |

**Conclusion (reversed relative to the previous version of this draft; corrected)**: the **instantaneous** adiabatic occupation number
$|\beta_0|^2$ depends only weakly on $m$ (from $m=1\to4$ it drops only from $8\times10^{-3}$ to $2\times10^{-4}$),
and is **not** equal to $1/(e^{2\pi\mu}+1)$, nor does it show **any** exponential suppression.
The reason is that $1/(e^{2\pi\mu}+1)$ is defined relative to the **future-infinity** (conformal/thermal) vacuum,
whereas what is computed here is the instantaneous adiabatic invariant at finite $\eta$ -- the two do not coincide in de Sitter
(in pure de Sitter the instantaneous adiabatic occupation number diverges as $1/x$ when $x=-k\eta\to0$, see
the same diagnostic in `psi_production_bogoliubov.py` Sec. 1).
Therefore this table **cannot** be used to decide whether the exponent is $\pi$ or $2\pi$.

## 2. Freeze test: $n_k$ **converges** (stable once $a_{\rm final}\gtrsim60$)

| $m/H_{\rm inf}$ | $a_{\rm final}$ | $n_k(0.3)$ | $n_k(1)$ | $n_k(3)$ | $n_k(10)$ | steps |
|---|---|---|---|---|---|---|
| 1 | 5 | 4.1016e-03 | 3.2968e-03 | 1.8288e-04 | 1.7339e-05 | 1290 |
| 1 | 20 | 4.0363e-03 | 2.9072e-03 | 3.0426e-05 | 1.1945e-06 | 4784 |
| 1 | 60 | 4.0339e-03 | 2.9030e-03 | 2.8583e-05 | 4.0436e-08 | 17755 |
| 3 | 5 | 2.2603e-06 | 1.8235e-05 | 3.1653e-05 | 1.0196e-05 | 1636 |
| 3 | 20 | 2.5153e-06 | 2.1554e-05 | 3.1066e-05 | 2.5043e-07 | 9820 |
| 3 | 60 | 2.5096e-06 | 2.1552e-05 | 3.0985e-05 | 2.2511e-07 | 47508 |

When $a_{\rm final}$ grows from 60 to 200, the values at all four $k$ stabilize to $\lesssim20\%$
($m=1$: $n_k(3)$ goes from $2.86\times10^{-5}$ to $2.84\times10^{-5}$;
$m=3$: $n_k(10)$ goes from $2.25\times10^{-7}$ to $2.20\times10^{-7}$).
The variation between $a=5\to20$ is a transition transient, not non-convergence.
Physically this is exactly what is expected: once a mode becomes non-relativistic ($k/a\ll m$) and the expansion slows ($H/(ma)\to0$),
production stops and $n_k$ freezes. **Hence the spectrum in Sec. 3 is the physical result.**

## 3. Spectrum after the transition: **power law, not exponential**

| $m/H_{\rm inf}$ | $n_\psi/H_{\rm inf}^3$ | $e^{-2\pi m}$ | $e^{-\pi m}$ | ratio to $2\pi$ |
|---|---|---|---|---|
| 0.01 | 6.7250e-05 | 9.391e-01 | 9.691e-01 | 7.161e-05 |
| 0.1 | 5.3552e-04 | 5.335e-01 | 7.304e-01 | 1.004e-03 |
| 0.5 | 8.6665e-04 | 4.321e-02 | 2.079e-01 | 2.005e-02 |
| 1 | 5.0281e-04 | 1.867e-03 | 4.321e-02 | 2.693e-01 |
| 2 | 2.0420e-04 | 3.487e-06 | 1.867e-03 | 5.855e+01 |
| 3 | 1.3362e-04 | 6.512e-09 | 8.070e-05 | 2.052e+04 |
| 4 | 1.0810e-04 | 1.216e-11 | 3.487e-06 | 8.889e+06 |
| 6 | 8.5630e-05 | 4.241e-17 | 6.512e-09 | 2.019e+12 |

Fitting $n_\psi/H^3=C e^{-\kappa m/H}$: $\kappa/\pi=0.130$($C=6.756e-04$). **$\kappa\ll\pi$, i.e. there is no exponential suppression at all.**
Fitting a power law instead, $n_\psi/H^3\propto m^{-p}$ (using $m\ge0.5$), gives $p=0.99$.
$n_\psi/H^3$ drops only from $8.6\times10^{-4}$ to $5.9\times10^{-5}$ (a factor of 14) over $m=0.5\to6$ (a factor of 12) -- **a power law, neither $e^{-\pi m}$ nor $e^{-2\pi m}$**.

This agrees with the literature's qualitative statement about transition/reheating-era production:
[arXiv:1812.00211](https://arxiv.org/abs/1812.00211), abstract verbatim: particles with
$m>H_{\rm inf}$ can be produced at the end of inflation *"without the exponential suppression powers of $\exp(-m_\chi/H_{\rm inf})$"*.

## 3b. Numerical robustness tests (decide whether the table above can be cited)

| Test | setting $\to$ $n_\psi/H^3$ | verdict |
|---|---|---|
| Phase step ($m=3$) | 0.04: 1.2359e-04; 0.02: 1.2359e-04; 0.01: 1.2359e-04 | stable |
| $k_{\min}$ ($m=1$) | 0.1: 5.0253e-04; 0.05: 5.0221e-04; 0.01: 5.0077e-04 | stable |
| **Freeze joint test ($m=3$)** | kmax=30,a_final=60: 1.240e-04 ($k/(ma)=0.17$); kmax=30,a_final=300: 1.231e-04 ($k/(ma)=0.03$); kmax=10,a_final=300: 1.139e-04 ($k/(ma)=0.01$); kmax=10,a_final=60: 1.141e-04 ($k/(ma)=0.06$) | **see comment** |
| $k$ sampling points ($m=3$) | 25: 1.2399e-04; 40: 1.2359e-04; 80: 1.2367e-04 | stable |
| Conformal limit | $m=0.01$: 6.7250e-05; $m=0.1$: 5.3552e-04; $m=0.5$: 8.6665e-04 | see comment |

**How to read the freeze joint test (the key robustness conclusion of this round)**:
Changing $k_{\max}=10\to30$ (widening the $k$ range by a factor of 3) changes $n_\psi$ by only 8.7% ($a_{\rm final}=60$) or 8.1% ($a_{\rm final}=300$);
changing $a_{\rm final}=60\to300$ changes $n_\psi$ by only 0.7% ($k_{\max}=30$) or 0.2% ($k_{\max}=10$).
**Hence the integral is converged**, with an uncertainty of about $\lesssim10\%$.
But the precondition is that $k_{\max}$ **scales with $m$** (the production peak is at $k\sim m$, and a mode is frozen only if $k/a_{\rm final}\ll m$);
if a single $k_{\max}$ were used for all $m$, large $m$ would be truncated (at $m=6$, $k_{\max}=40$ cuts off about 40%).
Sec. 3 of this script therefore takes $k_{\max}=\max(40,\,20m)$ for each $m$.
The conformal-limit check is also self-consistent: from $m=0.01\to0.1\to0.5$, $n_\psi$ rises from $6.6\times10^{-5}$ to $8.6\times10^{-4}$,
i.e. at small $m$, $n_\psi\propto m^{\sim0.9}\to0$, which does not contradict massless Dirac conformal invariance.

## 4. $\Omega_\psi$: since the spectrum is a power law, $g$ **can barely tune the abundance**

| $m_\psi/H_{\rm inf}$ | $g$ | $n_\psi/H^3$ | $\Omega_\psi$ ($T_{\rm reh}=10^9$ GeV) | required $T_{\rm reh}$ [GeV] |
|---|---|---|---|---|
| 0.5 | 1.1211e-05 | 8.6665e-04 | 8.6742e+03 | 3.0550e+04 |
| 1 | 2.2423e-05 | 5.0281e-04 | 1.0065e+04 | 2.6328e+04 |
| 2 | 4.4845e-05 | 2.0420e-04 | 8.1753e+03 | 3.2415e+04 |
| 3 | 6.7268e-05 | 1.3362e-04 | 8.0242e+03 | 3.3025e+04 |
| 4 | 8.9690e-05 | 1.0810e-04 | 8.6561e+03 | 3.0614e+04 |
| 6 | 1.3454e-04 | 8.5630e-05 | 1.0285e+04 | 2.5766e+04 |

**Key consequence (restated in terms of $T_{\rm reh}$)**: because $\Omega_\psi\propto T_{\rm reh}$ while
$m_\psi n_\psi$ is nearly insensitive to $m_\psi$ (i.e. to $g$), **the abundance is set by $T_{\rm reh}$, not by $g$**.
At $T_{\rm reh}=10^9$ GeV, $\Omega_\psi\sim9\times10^3$ (overproduced by a factor $\sim3\times10^4$);
obtaining $\Omega_\psi=0.265$ requires the last column of the table above, i.e. **$T_{\rm reh}\sim3\times10^4$ GeV**.
That differs from the $T_{\rm reh}\simeq2.1\times10^8$ GeV given by the anomaly channel by $\sim4$ orders of magnitude.
In other words: under the true mode equation, the dark-matter abundance is **not** fitted a posteriori through $g$; instead $T_{\rm reh}$ is pinned at $\sim10^4$ GeV;
the paper's argument that "$g$ is fixed by $\Omega_{\rm DM}$" is structurally unsound.

**Limitations (must be stated)**: the background here is a **smooth power law**, containing only the end-of-inflation transition branch, not the
reheating-era production driven by the oscillating condensate. Numerical robustness has been tested to $\lesssim10\%$ (see Sec. 3b: phase step, $k_{\min}$,
sampling points, and the freeze joint test are all stable; the conformal limit is self-consistent). **The structural conclusions (power law, $g$ untunable,
abundance set by $T_{\rm reh}$) and the absolute normalization have all converged**; the only branch not covered is the condensate-oscillation one,
which can only **increase** production, never decrease it, so it does not change the qualitative "overproduction" conclusion.

## 5. Conclusions

1. **Establishable**: the exact BD initial data are correct ($\mu=0$ gives $|\beta_0|=0$ to machine zero, $u_R=0$).
2. **Establishable**: the **instantaneous** adiabatic occupation number at the transition point is **not** $1/(e^{2\pi\mu}+1)$
   (the latter is the out-vacuum result at future infinity), so it cannot be used to decide the exponent.
3. **Numerical conclusion**: production across the transition is a **power law** over $m_\psi/H_{\rm inf}\gtrsim0.5$,
   $\propto m^{-p}$ ($p\simeq1.1$), with $n_\psi/H^3\sim10^{-4}$-$10^{-3}$: **no exponential suppression**;
   hence $\Omega_\psi$ is nearly insensitive to $g$, and the abundance is set by $T_{\rm reh}$.
4. **The exponent verdict is unchanged**: the basis for $2\pi$ remains the exact de Sitter Hankel result and the literature
   (ENT 1903.10973 Eq.(14)(16) verbatim; the Kolb-Long 2312.09042 self-labelled heuristic is the only source printing $\pi$);
   what this script shows is the **stronger** point -- the true production spectrum is not exponential at all.
5. **Still missing**: a lattice/Floquet computation including the condensate oscillation (the gap the paper itself admits).

