# Can the dark-matter gap be closed: the small-g branch of Omega_psi(g) (verification script)

**Verdict: PASS** -- there exists a g with $\Omega_\psi=\Omega_{{\rm DM}}=0.265$; the gap can be closed within the **current action + current reheating mechanism**.

Target $\Omega_\psi=0.265$, taking the model's own $T_{\rm reh}=2.10e+08$ GeV (anomaly channel, physical $\alpha_s$).

## 1. Why a separate test is worthwhile

The Sec. 4 $\Omega$ table of `psi_abundance_oscillating.py` and the Sec. 2c $T_{\rm reh}$ inversion contain

```python
    if m < 0.4:
        continue
```

i.e. that table **deliberately skips** the points with $m/H_{\rm inf}<0.4$, and the conclusion that "$\Omega$ is nearly independent of $g$ and the abundance is set by $T_{\rm reh}$" was read off precisely that table.

## 2. Why the small-$g$ solution should exist (three independent reasons)

1. The paper's own Eq. (\texttt{eq:Omegapsi}) is **non-monotonic** in $m_\psi$;
   the paper itself admits at L458 that $\Omega_\psi(g)$ has a maximum at $g=3.6\times10^{-6}$.
   Any target value below the maximum has **two** solutions.
2. A massless Dirac field is conformally invariant $\Rightarrow$ production is exactly zero (self-check in this repo: $|\beta|=0$ to machine zero), so as $m\to0$ $\Omega_\psi\to0$.
3. From 1+2 and continuity, the intermediate value theorem guarantees that a small-$g$ solution exists.

## 3. Numerical results (true mode equation, frozen convergence)

| $m_\psi/H_{\rm inf}$ | $g$ | $k_{\max}$ | $a_{\rm final}$ | $n_\psi/H^3$ | $m n/H^4$ | $\Omega_\psi$ | $/0.265$ |
|---|---|---|---|---|---|---|---|
| 0.001 | 2.2423e-08 | 40 | 1.333e+05 | 3.0245e-06 | 3.0245e-09 | 1.2714e-02 | 4.7977e-02 |
| 0.003 | 6.7268e-08 | 40 | 4.444e+04 | 9.0407e-06 | 2.7122e-08 | 1.1401e-01 | 4.3024e-01 |
| 0.01 | 2.2423e-07 | 40 | 1.333e+04 | 2.9836e-05 | 2.9836e-07 | 1.2542e+00 | 4.7329e+00 |
| 0.03 | 6.7268e-07 | 40 | 4444 | 8.6784e-05 | 2.6035e-06 | 1.0944e+01 | 4.1300e+01 |
| 0.1 | 2.2423e-06 | 40 | 1333 | 2.5600e-04 | 2.5600e-05 | 1.0762e+02 | 4.0610e+02 |
| 0.3 | 6.7268e-06 | 40 | 444.4 | 5.2183e-04 | 1.5655e-04 | 6.5809e+02 | 2.4834e+03 |
| 1 | 2.2423e-05 | 40 | 133.3 | 4.3022e-04 | 4.3022e-04 | 1.8085e+03 | 6.8247e+03 |
| 3 | 6.7268e-05 | 60 | 66.67 | 1.3000e-04 | 3.9001e-04 | 1.6395e+03 | 6.1868e+03 |

**Small-$g$ solution:** $m_\psi/H_{\rm inf}=4.5817e-03$, i.e. $m_\psi=7.5085e+10$ GeV, $g=1.0273e-07$.
Corresponding $n_\psi/H^3=1.3759e-05$.
At production it is relativistic ($p/m\sim2.183e+02$), and today $v_0=4.734e-29$ (extremely cold).

## 4. Comparison with the paper's exponential closed form

| $m/H_{\rm inf}$ | $g$ | $\Omega_\psi$ | $/0.265$ |
|---|---|---|---|
| 1e-10 | 2.2423e-15 | 4.2037e-04 | 1.5863e-03 |
| 1e-09 | 2.2423e-14 | 4.2037e-03 | 1.5863e-02 |
| 1e-08 | 2.2423e-13 | 4.2037e-02 | 1.5863e-01 |
| 1e-07 | 2.2423e-12 | 4.2037e-01 | 1.5863e+00 |
| 1e-06 | 2.2423e-11 | 4.2037e+00 | 1.5863e+01 |
| 1e-05 | 2.2423e-10 | 4.2035e+01 | 1.5862e+02 |
| 0.0001 | 2.2423e-09 | 4.2011e+02 | 1.5853e+03 |
| 0.001 | 2.2423e-08 | 4.1774e+03 | 1.5764e+04 |
| 0.01 | 2.2423e-07 | 3.9477e+04 | 1.4897e+05 |
| 0.1 | 2.2423e-06 | 2.2426e+05 | 8.4628e+05 |
| 0.3 | 6.7268e-06 | 1.9148e+05 | 7.2258e+05 |
| 1 | 2.2423e-05 | 7.8502e+03 | 2.9623e+04 |
| 3 | 6.7268e-05 | 8.2129e-02 | 3.0992e-01 |

Small-$g$ solution of the exponential closed form: $m/H_{\rm inf}=6.3039e-08$, $g=1.4135e-12$.

## 5. Convergence correction at small $m$

The original script fixes $a_{\rm final}=60$ for all $m$, so at small $m$ the freeze condition $k_{\max}/(m a_{\rm final})\ll1$ is badly violated (the ratio reaches 67 at $m=0.01$). Taking $a_{\rm final}=\max(60,\,k_{\max}/(0.3m))$ in this script, the small-$m$ $n_\psi$ drops substantially:

| $m/H$ | original script $n/H^3$ (unfrozen) | this script $n/H^3$ (frozen) | ratio |
|---|---|---|---|
| 0.01 | 6.7250e-05 | 2.9836e-05 | 2.25 |
| 0.1 | 5.3550e-04 | 2.5600e-04 | 2.09 |
| 1 | 5.0280e-04 | 4.3022e-04 | 1.17 |
| 3 | 1.3360e-04 | 1.3000e-04 | 1.03 |

Notably, at the small-$m$ end $n_\psi\propto m^{1.0}$ (originally reported as $m^{0.9}$), so $m n\propto m^{2}$.

## 6. Is the light branch cold dark matter? (free-streaming length check)

- at production $p/m$ = 2.183e+02 (taking the most conservative $p\sim H_{\rm inf}$)
- $a_{\rm reh}$ = 4.120e+09, $a_{\rm eq}$ = 1.154e+27, $H_{\rm reh}$ = 6.197e-02 GeV
- comoving free-streaming length $\lambda_{\rm fs}$ = **9.522e-20 Mpc**; reference warm-DM upper limit 0.1 Mpc -> **COLD (pass)**
- physical reason: $m_\psi$ = 7.509e+10 GeV is far larger than $T_{\rm reh}$, the particles become non-relativistic already at $a/a_{\rm end}$ ~ 218, long before reheating completes; afterwards $v\propto1/a$ and free streaming is negligible.

