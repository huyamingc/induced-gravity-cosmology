# psi gravitational-production abundance: independent recomputation and exponent-coefficient audit (P0 backfill #2)

Target: `main.tex` L.421-465 (`eq:npsi`, `Omega_psi`, the g window, density ratios).
Method: derive the mode equation from the Dirac equation -> recompute the exact Bogoliubov exponent at high precision -> independently recompute the dilution factor
-> solve `Omega_psi = 0.265` with the two exponent coefficients, and check consistency with the paper's self-reported window.

## 1. Mode equation and exact index (self-derivation)

The rescaled field $\tilde\psi=a^{3/2}\psi$ satisfies the flat-form Dirac equation; taking the chiral representation and acting on
helicity eigenstates with $\sigma\!\cdot\!\nabla\to ikh$ ($s=kh$) gives

$$\partial_\eta u_R=+isu_R-imau_L,\qquad \partial_\eta u_L=-isu_L-imau_R.$$

With $P=u_R+u_L,\ M=u_R-u_L$, this decouples into

$$\boxed{\,u''+\bigl[k^2+m^2a^2\mp i\,m a'\bigr]u=0\,}$$

For pure de Sitter ($a=-1/(H\eta)$, $\mu=m/H$), the index equation gives
$\nu^2-\tfrac14=-(\mu^2\mp i\mu)=(\tfrac12\mp i\mu)^2$, i.e.

$$\nu=\tfrac12\mp i\,\frac{m}{H}\quad\text{(exact)}.$$

This matches Ema-Nakayama-Tang arXiv:1903.10973 Eq.(14)(16) verbatim
(that paper's mode equation $\partial_\tau^2u_\pm+[\omega_k^2\pm i(am)']u_\pm=0$,
solution $u_\pm\propto\sqrt{-\pi k\tau/4}\,e^{\pm\pi m/(2H)}H^{(1)}_{\nu_\pm}(-k\tau)$,
$\nu_\pm=\tfrac12\mp i m/H$). **Note that the index contains $m/H$, not $\sqrt{m^2/H^2-1/4}$.**

## 2. Exponent-coefficient audit: where $\pi m/H$ comes from and why it must be doubled

| $\mu=m/H$ | $|\Gamma(\tfrac12+i\mu)|^2$ | $\pi/\cosh(\pi\mu)$ | $\ln|\Gamma|^2/\mu\cdot(-1/\pi)$ | exact FD occupation $1/(e^{2\pi\mu}+1)$ | $\ln(\mathrm{FD})/\mu\cdot(-1/\pi)$ |
|---|---|---|---|---|---|
| 0.5 | 1.252040e+00 | 1.252040e+00 | -0.143096 | 4.142383e-02 | -6.367798 |
| 1 | 2.710150e-01 | 2.710150e-01 | 0.415579 | 1.863962e-03 | -6.285051 |
| 2 | 1.173345e-02 | 1.173345e-02 | 0.707493 | 3.487330e-06 | -6.283187 |
| 4 | 2.191162e-05 | 2.191162e-05 | 0.853746 | 1.216156e-11 | -6.283185 |
| 8 | 7.641331e-11 | 7.641331e-11 | 0.926873 | 1.479035e-22 | -6.283185 |

Reading: $|\Gamma(\tfrac12+i\mu)|^2=\pi/\cosh(\pi\mu)\simeq 2\pi e^{-\pi\mu}$ provides only
**one** $e^{-\pi\mu}$; the BD normalization of the modes additionally carries $e^{\pm\pi m/(2H)}$ (explicit in ENT Eq.(16)),
and the two helicities each contribute one $e^{-\pi\mu}$, which together give $e^{-2\pi\mu}$.
In the last table column the value is **$-2$** (not $-1$) for $\mu\gtrsim 2$, i.e. the log slope of the exact occupation number is $2\pi$.
**Counting only the $\Gamma$ factor while dropping the normalization factor yields exactly the paper's $e^{-\pi m/H}$.**

Literature verdict (externally verified): exact calculations universally give $e^{-2\pi m/H};
the only one printing $e^{-\pi m/H}$ is Kolb-Long, Rev. Mod. Phys. 97 (2025) arXiv:2312.09042,
and that paper explicitly labels it as only an **order-of-magnitude heuristic by analogy with the Schwinger effect** ("this will serve as a good guide"),
not the exact late-time $|\beta_k|^2$. Hence the exponent coefficient of `eq:npsi` should be changed to $2\pi$.

## 3. Independent recomputation of the dilution factor $(a_{\rm end}/a_0)^3$

$$\Bigl(\frac{a_{\rm end}}{a_0}\Bigr)^3=\underbrace{\frac{\rho_{\rm rad}(T_{\rm reh})}{\rho_{\rm end}}}_{(a_{\rm end}/a_{\rm reh})^3}\cdot\underbrace{\frac{g_{*s,0}T_0^3}{g_{*s,\rm reh}T_{\rm reh}^3}}_{(a_{\rm reh}/a_0)^3}=\frac{\pi^2}{30}\frac{g_*g_{*s,0}T_0^3}{\rho_{\rm end}g_{*s,\rm reh}}\,T_{\rm reh}$$

| $T_{\rm reh}$ [GeV] | $(a_{\rm end}/a_0)^3$ |
|---|---|
| 1e+06 | 1.0204e-95 |
| 1e+08 | 1.0204e-93 |
| 1e+09 | 1.0204e-92 |
| 1e+10 | 1.0204e-91 |
| 1e+12 | 1.0204e-89 |

At $T_{\rm reh}=10^9$ GeV this gives **1.020e-92**,
matching the paper's L.442 $\sim10^{-92}$ (**consistent**; the $T_{\rm reh}$ scaling also matches: $\propto T_{\rm reh}$).
That line needs no modification.

## 4. Solving $\Omega_\psi=0.265$: paper $\pi$ vs exact $2\pi$

| variant | $\kappa$ | small root $g$ | large root $g$ | large root $m_\psi/H_{\rm inf}$ | large root inside $g\in[10^{-5},10^{-4}]$? |
|---|---|---|---|---|---|
| paper_pi__T1e+09 | 3.141593 | 2.9684e-13 | 1.4268e-04 | 6.363 | False |
| exact_2pi__T1e+09 | 6.283185 | 2.9684e-13 | 6.8734e-05 | 3.065 | True |

Conclusion: **with the paper's own $\pi$, the required $g$ falls outside $[10^{-5},10^{-4}]$**;
with the exact $2\pi$, the required $g$ falls back inside the paper's self-reported window.
That is, correcting the exponent **does not** weaken the model; it aligns it with its own parameter window.
(At $g=10^{-5}$, $\Omega_\psi$ far exceeds $0.265$, so within the window only the large-root branch is usable.)

## 5. Density-ratio check (the paper's L.465 values $10^{-13}$ and $10^{-18}$)

| variant | $g$ | $m_\psi/H_{\rm inf}$ | bare $m_\psi H_{\rm inf}^3$ | bare$/\rho_\chi(5\times10^{63})$ | with exponent $\rho_\psi(a_{\rm end})$ | $/\rho_{\rm end}$ | $/\rho_{\rm rad}(T_{\rm reh})$ |
|---|---|---|---|---|---|---|---|
| paper_pi | 1.4268e-04 | 6.363 | 4.5897e+53 | 9.1793e-11 | 9.5485e+44 | 5.8431e-19 | 5.8431e-19 |
| exact_2pi | 6.8734e-05 | 3.065 | 2.2110e+53 | 4.4220e-11 | 9.5485e+44 | 5.8431e-19 | 5.8431e-19 |

Two conclusions:
1. **$\rho_\psi/\rho_\chi$ and $\rho_\psi/\rho_{\rm rad}$ are the same number at reheating** ($\rho_{\rm rad}(T_{\rm reh})=\rho_{\rm cond}(a_{\rm reh})$; the two chains are identical, identity check in the table 0.00e+00). Yet L.465 of the paper writes the same quantity as two values $10^{-13}$ and $10^{-18}$, **mutually off by $10^5$**.
2. The correct value $\approx6\times10^{-19}$ matches the paper's $10^{-18}$ and differs from $10^{-13}$ by 6 orders of magnitude. Hence the $10^{-13}$ at L.465 should be changed to $\sim10^{-18}$.
(Origin of the $10^{-13}$: when writing $\rho_\psi\sim m_\psi H_{\rm inf}^3$ the paper drops the exponential factor; the bare value $m_\psi H^3$ at $m_\psi\simeq3H$ gives $\sim10^{-10}$, still not $10^{-13}$.)

