# Induced-Gravity Cosmology (EPJC submission repository)

Paper: **Induced-Gravity Cosmology: Inflation, Dark Energy, and Dark Matter from a Common Scalar Origin**

Target journal: **Eur. Phys. J. C** (Springer Nature `sn-jnl`; SCOAP3 covers the journal, APC = 0).

> **Version status (2026-12-17).** `main.tex` and `main.pdf` are now the
> **v3 main manuscript** (59 pages). The original manuscript is frozen at
> [`archive/original_v1/main.tex`](archive/original_v1/main.tex) and
> [`archive/original_v1/main.pdf`](archive/original_v1/main.pdf), with
> SHA-256 snapshots in `archive/original_v1/SHA256SUMS.txt`. The pre-promotion
> v3 copy is in `archive/v3_promotion/`. The old 152-claim provenance and
> `run_all.py` description below documents the **frozen v1 baseline**, not the
> active v3 manuscript. The active paper gate is `scripts/v3_verify.py`,
> `scripts/verify_v3_claims.py`, `scripts/v3_regression.py`,
> `scripts/audit_v3_prose.py` and `scripts/audit_repository_layout.py`.
> A detailed Chinese continuation record is in
> [`SESSION_HANDOFF.md`](SESSION_HANDOFF.md).
>
> **Resolved tree-level normalization (2026-12-17 16:00, applied).**
> Expanding $\Omega^{-2}=e^{-2\chi/f}$ gives
> $\mathcal L\supset-2g_\chi\chi|DH|^2$ (a factor 2 missed in the earlier
> $32\pi$ normalization). The manuscript, the v3 gates and the tables now use
> the corrected self-consistent benchmark
> $\Gamma_{\chi\to HH}=35.285$ GeV, $T_{\rm reh}=5.011\times10^9$ GeV,
> $N=51.278$, $g=3.204\times10^{-8}$, $m_\psi=2.342\times10^{10}$ GeV.
> See [`wolfram/results/tree_normalization_audit_2026_12_17.md`](wolfram/results/tree_normalization_audit_2026_12_17.md)
> and `scripts/audit_tree_normalization.py` for the derivation and the
> factor-by-factor check. The old $32\pi$ point is stored in
> `scripts/chi_to_hh_check.json` as `superseded_wrong_32pi_point`.
>
> **Prose consistency repair (2026-12-17):** the active `main.tex` no longer
> carries values left from the old $T_{\rm reh}=10^9$ GeV or $2.1\times10^8$ GeV
> benchmarks. The corrected derived quantities are independently checked by
> `scripts/audit_v3_prose.py`; the active benchmark numbers themselves are
> unchanged. The active PDF is now 59 pages after the display-equation split.
>
> **Physics-clarification pass (2026-12-17, same day).** The frame-dependent
> $R^2$ comparison for the graviton-pair channel was removed; the channel is
> stated only as a tree-level Einstein-frame statement at the minimum. The
> hard-tadpole values are now explicitly at $\mu=m_\psi$ and the coefficient is
> declared scale-dependent. The unsourced $\Delta w\le10^{-10}$ was replaced
> by the explicit budget (largest entry $5.7\times10^{-60}$, total below
> $10^{-59}$). The 4.5 e-fold Floquet scan is explicitly stated not to exclude
> resonance, and the anomaly-width normalization and $\lambda_{\rm self}$ were
> clarified/corrected. No headline number changed.

In pure induced gravity, a single real scalar $\Phi$ with non-minimal coupling
$\xi\Phi^2R$ and a $\mathbb{Z}_2$-symmetric potential generates the Planck mass
and, through the same VEV, inflation, dark matter, and a frozen dark-energy
constant $V_c$. The inflationary sector is Starobinsky-like under the locked
$N=\ln(a_{\rm end}/a_*)$ convention; the dark-matter fermion $\psi$ is stable
and matched on the **light branch**; the late-time dark-energy sector predicts
$w_0=-1$ and is therefore exposed to DESI DR2.

**Last active verification** (author machine, Python 3.13): `v3_verify.py`
exit 0; `verify_v3_claims.py` 14 claims / 0 failures; `v3_regression.py`
exit 0; `audit_v3_prose.py` 60 checks / 0 failures; `audit_tex_numbers.py`
exit 0; `audit_repository_layout.py` 19 checks / 0 failures;
`pdflatex main.tex` twice exit 0; active PDF **59 pages** (no overfull boxes
and no undefined references in the final build). The old v1 baseline audits
(152 claims, 93 consistency checks) remain historical records for
`archive/original_v1/`, not a certification of the current v3 main.

## Project map (roles → files)

| Role | File |
|---|---|
| ORCH (v3) | `scripts/v3_verify.py`, `scripts/verify_v3_claims.py`, `scripts/v3_regression.py` |
| AUDIT (v3 derived prose) | `scripts/audit_v3_prose.py` → `scripts/v3_prose_audit_report.md` |
| AUDIT (layout) | `scripts/audit_repository_layout.py` → `scripts/repository_layout_report.json`, `scripts/repository_layout_report.md` |
| ORCH (frozen v1 baseline) | `scripts/run_all.py` |
| LIB | `scripts/cosmo_model.py`, `scripts/derive_from_action.py`, `scripts/order_estimates.py` |
| COMPUTE (v3 active) | `scripts/chi_to_hh_check.py`, `scripts/rematch_after_higgs.py`, `scripts/treh_error_band_v3.py`, `scripts/audit_hard_tadpole_v3.py`, `scripts/floquet_higgs_check.py`, `scripts/floquet_expanding_higgs.py` |
| COMPUTE (shared / v1 lineage) | `scripts/lock_n_convention.py`, `scripts/background_and_reheating.py`, `scripts/psi_*.py`, `scripts/dm_gap_closure_test.py`, `scripts/treh_error_band.py`, `scripts/residual_quintessence.py` |
| PLOT | `scripts/fig1_einstein_potential.py`, `scripts/fig2_ns_r.py`, `scripts/fig3_domain_wall.py` |
| PACKAGING | `scripts/make_submission_zip.py` → `submission/EPJC_v3_source_2026-12-17.zip` |
| Wolfram diagram-count helper | `scripts/count_ff_diagrams.py` |
| CLAIM (v3 active) | `scripts/verify_v3_claims.py` (14 active claims) |
| CLAIM (v1 frozen baseline) | `scripts/verify_numerics.py` (152 old claims) |
| TABLE (v1 frozen baseline) | `scripts/consistency_checks.py` |
| STALE (v1 frozen baseline) | `scripts/audit_tex_numbers.py`, `scripts/audit_provenance.py` |
| RNUM (v1 frozen baseline) | `scripts/audit_readme_numbers.py` |
| PMAP (v1 frozen baseline) | `scripts/provenance_map.py` |
| Manuscript (active) | `main.tex` = v3 |
| Frozen original | `archive/original_v1/main.tex`, `archive/original_v1/main.pdf`, `archive/original_v1/SHA256SUMS.txt` |
| One-loop Wolfram work area | `wolfram/README.md` (models, scripts, results, logs, archive) |
| Continuation handoff | `SESSION_HANDOFF.md` |

## Repository layout

```text
main.tex     # active v3 manuscript (EPJC / sn-jnl)
main.pdf     # compiled active v3 output (pdflatex x2; page count in status line)
archive/original_v1/              # frozen original v1 main.tex/main.pdf + SHA-256
archive/v3_promotion/             # pre-promotion v3 source/PDF
wolfram/                          # FeynRules/FeynArts/FeynCalc one-loop work area
  models/ scripts/ results/ logs/ setup/ vendor/ archive/
sn-jnl.cls               # Springer Nature journal class
sn-mathphys-num.bst      # numbered physics bibliography style
figures/*.pdf            # figures included by the manuscript
scripts/*.py             # numerical verification, audits, and figure scripts
scripts/*.md, *.json     # v1 generated reports are ignored; selected v3 inputs/outputs are force-tracked
docs/README.md, docs/v1_to_v3_change_review.md, docs/v1_to_v3_unified.diff
docs/v3/                   # preserved v3 working documents (history; not submission)
requirements.txt          # pinned Python dependencies for the active scripts
MAINTENANCE.md            # public maintainer history; excluded from the journal source zip
SESSION_HANDOFF.md        # continuation record; excluded from the journal source zip
README.md
LICENSE                  # MIT for the code; manuscript text (c) the author
.gitignore
.gitattributes
```

Figure filenames on disk:

| File | Script that writes it | Role |
|---|---|---|
| `figures/fig1_VE_potential.pdf` | `scripts/fig1_einstein_potential.py` | Einstein-frame potential |
| `figures/fig2_ns_r.pdf` | `scripts/fig2_ns_r.py` | $(n_s,r)$ vs locked $N$ |
| `figures/fig3_domain_wall.pdf` | `scripts/fig3_domain_wall.py` | $\mathbb{Z}_2$ domain wall |

## Compilation

```powershell
cd <repository root>
pdflatex -interaction=nonstopmode -halt-on-error main.tex
pdflatex -interaction=nonstopmode -halt-on-error main.tex
```

Dependencies: `sn-jnl.cls`, `sn-mathphys-num.bst`, `figures/*.pdf`.
The bibliography is inlined as `thebibliography`; **no** bibtex/biber pass is needed.

Expect harmless `hyperref` PDF-bookmark warnings in the `.log`; there are no
compilation errors, undefined references or overfull boxes in the final v3
build. The long display equations for the benchmark scales, dark-matter
matching and Higgs kinetic term were split with `aligned` to remove the
previous overfull boxes.

## Document class and format

- `\documentclass[pdflatex,sn-mathphys-num]{sn-jnl}`
- EPJC: abstract 150–250 words; Declarations (Funding / Competing interests /
  Data / Code / Author contributions / AI-assisted tools)
- Independent researcher; affiliation records the city/country of residence
  (Guiyang, Guizhou, China). ORCID: 0009-0003-1406-0485
- Funding: no funding was received for this study
- Data availability: the active v3 results are regenerated by the commands under
  "Reproducing the v3 headline"; `scripts/run_all.py` verifies only the archived v1 baseline
- Code availability: this repository (MIT for code)
- AI use: declared in the manuscript Acknowledgements (Springer Nature policy)

## Numerical scripts

**Active v3 verification.** The active checks are the v3 commands in the
"Reproducing the v3 headline" subsection below, together with the layout audit
and the prose-consistency audit `scripts/audit_v3_prose.py`. They are
summarised in the Project map above. There is no single legacy orchestrator
for the v3 calculation.

```powershell
python -m venv scripts\.venv
scripts\.venv\Scripts\python.exe -m pip install -r requirements.txt
$env:PYTHONUNBUFFERED=1
```

`requirements.txt` pins the versions measured on Python 3.13. `numba` is
optional for correctness: `psi_mode_oscillating.py` falls back to pure Python
without it, but the quoted speed assumes the compiled core.

> **Legacy v1 baseline notice.** The 152-claim registry, `run_all.py`,
> `consistency_checks.py`, `audit_readme_numbers.py`, `audit_provenance.py`,
> and the generated provenance block in this README were written for the
> original manuscript now frozen at `archive/original_v1/`. They are retained
> as historical reproducibility records and are **not** the active v3 gate.
> `run_all.py` runs none of the active v3 scripts and is **not** the entry
> point for this work. `audit_tex_numbers.py` is a v1-era auditor but still
> scans the shared active `main.tex`; after the v3 consistency repair it exits
> zero, and it remains a useful regression check for its legacy patterns.
> `audit_v3_prose.py` is the active regression gate for the corrected v3
> derived numbers and prose claims.

### Legacy v1 scripts and their roles (not the v3 gate)

The table below is the historical v1 role list. Its "current paper" and
"every claim" wording refers to the frozen original, not to the active v3
manuscript. Shared libraries such as `cosmo_model.py` and
`order_estimates.py` are imported by active scripts as well as by this old
pipeline; `run_all.py` is the frozen-v1 orchestrator only.

| Script | Role | Content |
|---|---|---|
| `lock_n_convention.py` | **exact / source of Table I** | Authoritative locked-N grid: $\lambda_0$ inverted from $A_s$ at fixed $N$, exact potential slow roll, and the $T_{\rm reh}^*(N)$ matching. Every cell of Table I (`tab:sens`) is produced here |
| `derive_from_action.py` | exact / independent derivation | Rebuilds the model from the action alone; holds the exact $A_s$ inversion and the $N(T_{\rm reh})$ matching used elsewhere |
| `background_and_reheating.py` | exact / cross-check | Exact KG integration of the e-fold equations, the $N$ window, and reheating channels; recomputes $T_{\rm reh}^*(N)$ from first principles as a check on Table I |
| `cosmo_model.py` | exact / shared library | Single source of $x_{\rm end}$, end-of-inflation ratios, reheating dilution, and the memoised `lambda0_for_As_locked` wrapper |
| `order_estimates.py` | exact inputs / order-of-magnitude library | Single source for the closed forms behind every claim the paper prints with a leading `~` (convention: "Exact values vs order-of-magnitude claims" below) |
| `psi_production_bogoliubov.py` | exact / cross-check | de Sitter exponent $2\pi$ audit, $g$ matching |
| `psi_abundance_oscillating.py` | exact / cross-check | Cross-transition mode equation (power-law spectrum) |
| `dm_gap_closure_test.py` | exact / cross-check | Small-$g$ light branch and free-streaming length |
| `psi_mode_oscillating.py` | **exact / primary normalization** | Mode integration on the exact homogeneous background through the oscillating-condensate era: controlled backgrounds (`p2` anchor, period-averaged and exact), the convergence/unitarity/conformal validation battery, and the final abundance matching of Sec. V. Reports the oscillating-condensate factor $R=n_{\rm exact}/n_{\rm avg}\simeq1.24$ and the transition-shape systematic separately |
| `treh_error_band.py` | exact / error propagation | $T_{\rm reh}$ uncertainty $\to$ $(N,n_s,r)$ and the $(g,m_\psi)$ window |
| `residual_quintessence.py` | exact / cross-check | Two-fluid integration, $\Delta w$ budget |
| `verify_numerics.py` | audit | Recomputes every quantitative claim printed in the paper from the current scripts |
| `consistency_checks.py` | audit | Parses Table I and Table 2 from the `.tex`, checks cells against producing scripts, compares independent routes, and verifies figure links in both directions |
| `audit_tex_numbers.py` | v1-era audit, still scans active `main.tex` | Scans for its historical superseded values and wording. Its former fixed window-cooccurrence rule is obsolete after the 2026-12-17 repair; the active window and derived-number checks are in `audit_v3_prose.py` |
| `audit_provenance.py` | audit | Reverse sweep of the `.tex` magnitudes; writes `provenance_coverage.json/.md` (mechanism and classification: "Reverse provenance" below) |
| `audit_readme_numbers.py` | audit | Recomputes the prose numbers in this README from the scripts; a reworded sentence that loses coverage is a failure |
| `provenance_map.py` | audit / documentation | Parses `verify_numerics.py` and regenerates the Data-provenance block in this README |
| `fig1_einstein_potential.py`, `fig2_ns_r.py`, `fig3_domain_wall.py` | figure | Generate `figures/*.pdf`. Each figure has exactly one writer |

`provenance_map.py` must run after `verify_numerics.py` and before
`audit_readme_numbers.py`, because it rewrites a block of this README that the
README audit then reads. `audit_provenance.py` also runs after
`verify_numerics.py`, because it resolves the printed values from the claim
registrations.

> **Archived v1 provenance.** The forward/reverse/exemption text and the
> generated block below describe the frozen original in `archive/original_v1/`,
> not the active v3 manuscript. Their "every number" statements and pass
> counts must not be read as v3 certification. Active v3 claims are the 14
> entries in `verify_v3_claims.py` plus `audit_v3_prose.py`.

## Legacy v1 forward provenance

Every number the manuscript quotes from the model is produced by a script in
`scripts/`, stored as a `.json`/`.md` artefact, and re-checked by
`verify_numerics.py` (every registered `claim(...)` call) and
`consistency_checks.py` (every table cell). The generated block at the bottom
of this file maps each claim to the exact expression the audit evaluates.

## Legacy v1 reverse provenance

The forward chain cannot see a number that was never registered, so
`scripts/audit_provenance.py` runs the reverse direction: it extracts every
scientific magnitude from `main.tex` (a `x 10^b` in any notation
plus bare `10^b` with `|b| >= 3`, cross-references masked) and requires each
one to be a registered claim, a checked table cell, a declared external input
(observational value, definitional constant, parameter choice), historical
comparison wording, or an entry of its `EXEMPT` table -- otherwise
`run_all.py` fails.

Coverage: **443 scientific magnitudes** classified, **152 registered claim call sites**, **0 untraced magnitudes** (any untraced value fails `run_all.py`).

## Legacy v1 exemptions

The `EXEMPT` dictionary in `scripts/audit_provenance.py` is the only door for
sourceless magnitudes, one reason per entry. Four categories live there:
bound targets whose enforcement is itself a registered boolean claim
(`Delta xi <= 1e-6`, unitarity `1e-12`, `Delta w <= 1e-10`), decade roundings
of registered values (`m_chi ~ 1e13`, `V_0 ~ 1e63`, `Phi_V ~ 1e17`), pure
parametric estimates the text marks with `~`/`leq` and no closed form
(magnetic seeds, mixing angles, indirect-detection orders), and values guarded
by the other auditors (`7.46e-8` by `audit_tex_numbers`, the dilution factor
by `consistency_checks`).

## Legacy v1 new-number workflow

1. Write the number into `main.tex`.
2. Produce it: a closed form in `order_estimates.py`, or an artefact from the
   script that computes it.
3. Register it: a `claim(...)` in `verify_numerics.py` (table cells go through
   `consistency_checks.py` instead); sourceless magnitudes go to `EXEMPT`
   (rules: "Exemptions" below).
4. Run the audits (fast path above) — all must exit 0.
5. Re-run `provenance_map.py` so the generated block below stays current.

## Legacy v1 known corrections (found by the reverse sweep, not a referee)

- *Numerical errors (2):* App. D quoted an `$m_\chi/H$` floor of `1e50`, which
  overstates the smallest ratio by ~37 decades (real values: `~5e14` at the
  model's own reheating temperature, `2.3e55` today) — rewritten. The App. D5c
  required-suppression factor `2e26–2e77` disagreed with the same sentence's
  own `rho_cond(a_end) ~ 3e63` by 29x — corrected to `4e27–4e78`.
- *Decade roundings (4):* the Sec. VI radiative-correction decade `1e41` (real
  `8.7e41`) and tuning decade `1e88–1e99` (real `3.5e88–2.8e98`), and the
  domain-wall `e^{-3N} ~ 1e-65` (real `8.7e-67`), were moved to the decades the
  locked constants actually give.

## Dark-matter convention (paper Sec. V; active v3 benchmark)

The active benchmark is $T_{\rm reh}=5.011\times10^9$ GeV. Rematching the
saved exact homogeneous-background mode-equation spectrum at this temperature
gives $g=3.2045\times10^{-8}$, $m_\psi=2.3420\times10^{10}$ GeV and
$m_\psi/H_{\rm inf}=1.4641\times10^{-3}$, with the benchmark
$H_{\rm inf}=1.5995\times10^{13}$ GeV. The light branch at
$m_\psi\ll H_{\rm inf}$ is the relevant abundance-matched solution; the heavy
branch overproduces. The matching imposes $\Omega_\psi=0.265$ at the homogeneous
level. A fresh mode integration on the $N=51.28$ background remains open.

The density is quoted with the benchmark $H_{\rm inf}$:
$n_\psi/H_{\rm inf}^3=1.99\times10^{-6}$. In the saved-spectrum normalization
$H_{\rm inf}^{\rm(spec)}=1.6388\times10^{13}$ GeV its direct value is
$1.85\times10^{-6}$; these are the same physical density. The rematch uses the
saved-spectrum dilution $5.11\times10^{-92}$. Replacing it by the $N=51.28$
end density, $5.37\times10^{-92}$, would lower the matched $g$ by about 2.3%.
This 5% normalization difference is within the stated fresh-background
systematic; it does not change the headline quoted above.

`treh_error_band_v3.py` anchors the window at the active benchmark. On the
light branch $g$ and $m_\psi$ scale approximately as $T_{\rm reh}^{-1/2}$;
across a factor-100 band in $T_{\rm reh}$ they move by a factor 10, while
$n_s$ moves by about $1.1\times10^{-3}$ and $r$ by about 5.5%. That table is a
scaling propagation anchored at the directly rematched point, not a set of
independent abundance matches.

The older transition-only solution and the former factor-1.48 multiplier are
archived v1 material, not current benchmark values. All active derived
numbers are checked by `scripts/audit_v3_prose.py`.

## Exact values vs order-of-magnitude claims

- **A value produced by an exact script** (`lock_n_convention.py`,
  `derive_from_action.py`, `background_and_reheating.py`, …) may be quoted to
  the digits the manuscript prints. Shared constants such as $x_{\rm end}$ and
  $V_{\rm end}/V_0$ live in `cosmo_model.py` so they cannot drift between
  scripts; `consistency_checks.py` fails if a hand-copied literal reappears.
- **A claim the paper prints with a leading `~`** is order-of-magnitude as
  physics (closed form, or depends on microscopic coefficients the model does
  not derive). `verify_numerics.py` checks these in an `order` tolerance class
  measured in decades: a factor of ~2 passes, a factor of 10 does not. Do not
  quote them for precise values. Their formulas live in `order_estimates.py`;
  new scripts must import that module rather than re-derive them.

## Data provenance: manuscript number → producing function

**Maintenance rule.** To add or change a manuscript number, follow the
"New-number workflow" above. The table below is regenerated automatically by
`scripts/provenance_map.py` from the `claim(...)` calls — do not hand-edit it.

<!-- BEGIN PROVENANCE (generated by scripts/provenance_map.py) -->
Every quantitative claim in `main.tex` is registered exactly once
as a `claim(...)` call in `scripts/verify_numerics.py`.  The table below is
extracted from that file, so it cannot drift from the audit it describes:
the third column IS the expression the audit evaluates.

- call sites listed below: **152**
- of which inside a loop (so one site evaluates several times): **0**
- entries `verify_numerics.py` reports at run time: see the header of
  `scripts/verification_report.md`

Symbols appearing in the third column:

| symbol | resolves to |
|---|---|
| `BETA` | `p50['beta_p']` |
| `C_TAD` | `2.0 * G_DM ** 4 * oe.M_P ** 4 / (16.0 * math.pi ** 2 * XI ** 2)` |
| `G_EXACT` | `pm['matching']['exact']['g'] if pm else None` |
| `H0` | `rq['constants']['H0_GeV'] if rq else dfa.H0_GeV_v2()` |
| `H0C` | `rq['constants']['H0_GeV']` |
| `H_INF` | `p50['H_inf']` |
| `M_CHI` | `p50['m_chi']` |
| `M_OVER_H_EXACT` | `pm['matching']['exact']['m_over_Hinf'] if pm else None` |
| `M_PSI` | `dmg['m_star_powerlaw'] * H_INF if dmg else None` |
| `M_PSI_EXACT` | `pm['matching']['exact']['m_psi_GeV'] if pm else None` |
| `PHI_MIN` | `C_TAD / (M_CHI ** 2 * oe.M_P ** 2 * (6.0 + 1.0 / XI))` |
| `PhiV` | `teb['Phi_V_GeV'] if teb else None` |
| `RHO_DM` | `0.265 * rq['constants']['RHO_C']` |
| `RHO_END` | `rq['constants']['rho_end']` |
| `SIGMA_DW` | `4.0 / 3.0 * math.sqrt(lam0 / 2.0) * PHI_V ** 3` |
| `T50` | `lk.T_reh_for_N_derived(p50, 50.0)` |
| `T51` | `lk.T_reh_for_N_derived(lk.point(XI, 51.0), 51.0)` |
| `T56` | `lk.T_reh_for_N_derived(lk.point(XI, 56.0), 56.0)` |
| `V_C` | `rq['constants']['V_C']` |
| `V_END` | `rq['constants']['V_end']` |
| `XI` | `11.1` |
| `_drift` | `max((c[b]['unitarity_drift_max'] for c in pm['convergence'].values() for b in ('avg', 'exact')))` |
| `_v1dev` | `max((abs(r['ratio'] - 1.0) for r in pm['reproduction_p2']))` |
| `bar` | `background_and_reheating` module |
| `bog` | `psi_production_bogoliubov.json` |
| `br` | `background_and_reheating.json` |
| `dA` | `XI * 9.2 * H0C ** 2 / (lam0 * PhiV ** 2)` |
| `dmg` | `dm_gap_closure_test.json` |
| `dw` | `rq['delta_w']` |
| `dxi_tot` | `oe.delta_xi_total(XI, lam0, oe.G_ANOM)` |
| `fnl` | `oe.f_nl_local(p50['ns'])` |
| `g10` | `next((r['g'] for r in teb['rows'] if abs(r['T_reh_GeV'] - 10000000000.0) / 10000000000.0 < 0.001), None)` |
| `g_am` | `G_EXACT if G_EXACT else 1.5e-07` |
| `g_hi` | `next((r['g'] for r in teb['rows'] if abs(r['T_reh_GeV'] - 100000000.0) / 100000000.0 < 0.001), None)` |
| `g_kin` | `oe.g_kinematic(p50['m_chi'], XI)` |
| `g_lo` | `next((r['g'] for r in teb['rows'] if abs(r['T_reh_GeV'] - 1000000000.0) / 1000000000.0 < 0.001), None)` |
| `hi` | `RHO_DM * (1000000000000000.0 / 2.36e-13) ** 3` |
| `lam0` | `p50['lambda0']` |
| `lk` | `lock_n_convention` module |
| `lo` | `RHO_DM * (0.01 / 2.36e-13) ** 3` |
| `m10` | `next((r['m_psi_GeV'] for r in teb['rows'] if abs(r['T_reh_GeV'] - 10000000000.0) / 10000000000.0 < 0.001), None)` |
| `m_hi` | `next((r['m_psi_GeV'] for r in teb['rows'] if abs(r['T_reh_GeV'] - 100000000.0) / 100000000.0 < 0.001), None)` |
| `m_lo` | `next((r['m_psi_GeV'] for r in teb['rows'] if abs(r['T_reh_GeV'] - 1000000000.0) / 1000000000.0 < 0.001), None)` |
| `mult` | `pm['g_shift']['g_avg_over_paper_transition_only'] * pm['g_shift']['g_exact_over_g_avg']` |
| `nw` | `bar.solve_N_max()` |
| `oe` | `order_estimates` module |
| `omega3` | `0.265 * (3.0 * rows_n[3.0]) / (m_match * dmg['n_star_powerlaw'])` |
| `p50` | `lk.point(XI, 50.0)` |
| `p55` | `lk.point(XI, 55.0)` |
| `phys` | `[r for r in rows if r['label'].startswith('physical')]` |
| `pm` | `psi_mode_oscillating.json` |
| `rho_c` | `rq['constants']['RHO_C']` |
| `rho_psi` | `m_row * dmg['n_star_powerlaw'] * (g_row / dmg['g_star_powerlaw']) * H_INF ** 3` |
| `rmax` | `max((lk.point(XI, float(n))['r'] for n in range(45, 56)))` |
| `rq` | `residual_quintessence.json` |
| `s` | `teb['summary']` |
| `sc` | `rq.get('stable_condensate', {}).get('no_pulse', {})` |
| `sig_ov_m` | `oe.sigma_psipsi_over_m(M_PSI_EXACT)` |
| `slope` | `(math.log(teb['rows'][-1]['lambda_fs_Mpc']) - math.log(teb['rows'][0]['lambda_fs_Mpc'])) / (math.log(teb['rows'][-1]['m_over_H_derived']) - math.log(teb['rows'][0]['m_over_H_derived']))` |
| `teb` | `treh_error_band.json` |
| `treh_hi` | `pao['T_reh_required'].get('3')` |

**III inflation** (23 call sites)

| manuscript quantity | where | produced by |
|---|---|---|
| lambda0 at N=50 | abstract / Table I | `p50['lambda0']` |
| n_s at N=50 | abstract / Table I | `p50['ns']` |
| r at N=50 | abstract / Table I | `p50['r']` |
| n_s at N=55 | Table I | `p55['ns']` |
| r at N=55 | Table I | `p55['r']` |
| H_inf at N=50 | text / Table I | `p50['H_inf']` |
| m_chi at N=50 | text / Table I | `p50['m_chi']` |
| V0 | Sec. III | `p50['V0']` |
| beta_p | Eq. (Nint) | `p50['beta_p']` |
| x_end | App. D0 | `bar.X_END` |
| eps_H(x_end) | App. D0 | `br['slowroll']['eps_H_end'] if br else None` |
| V_end/V0 | App. D0 | `br['slowroll']['V_end_frac_of_V0'] if br else None` |
| K_end/V_end | Sec. III / App. D0 | `br['slowroll']['K_over_V_end'] if br else None` |
| rho_end/V_end | Sec. III | `br['background']['rho_end_over_V_end'] if br else None` |
| max r over the 2-sigma band | Sec. III | `rmax` |
| f_NL^local | Sec. III (non-Gaussianity) | `fnl` |
| N_max (proper rho_end ceiling) | Sec. III / App. D0 | `nw['N_max_proper']` |
| N_max (naive V_end^{1/4} ceiling) | App. D0 | `nw['N_max_naive_Vend14']` |
| T_reh*(50) | Sec. III / Table I | `T50` |
| T_reh*(56) | Sec. III | `T56` |
| T_reh*(51) | App. A / Table I | `T51` |
| T_reh~1e9 GeV maps to N | abstract / Sec. III | `lk.N_derived_for_T(p50, 1000000000.0)` |
| T_reh~2.1e8 GeV maps to N | Table 2 row 2 | `lk.N_derived_for_T(p50, 210000000.0)` |

**IV reheating** (9 call sites)

| manuscript quantity | where | produced by |
|---|---|---|
| T_reh^inst at N=50 | Sec. IV | `bar.T_reh_inst(50.0)` |
| T_reh^inst at N=56 | Sec. III (ceiling that excludes N>=56) | `bar.T_reh_inst(56.0)` |
| alpha_s(m_chi) | Sec. IV | `phys[0]['alpha_s']` |
| Gamma_chi->gg | Sec. IV | `phys[0]['Gamma_GeV']` |
| T_reh^(anomaly) | Sec. IV | `phys[0]['T_reh_GeV']` |
| parametric-resonance q (top) | Sec. IV | `oe.mathieu_q(oe.M_TOP, p50['m_chi'])` |
| Gamma_therm/H at T=1e9 | Sec. IV / Sec. XII | `oe.gamma_therm_over_H(1000000000.0)` |
| alpha_s at T=1e9 GeV | Sec. XII #17 | `oe.alpha_s_running(1000000000.0)` |
| initial gravitational pulse rho_rad(a_end) | Sec. IV | `rq['constants']['rho_pulse']` |

**V dark matter** (50 call sites)

| manuscript quantity | where | produced by |
|---|---|---|
| Phi_V | Sec. V | `teb['Phi_V_GeV']` |
| g (transition-only baseline) | Sec. V (labelled baseline) | `dmg['g_star_powerlaw']` |
| m_psi (transition-only baseline) | Sec. V (labelled baseline) | `M_PSI` |
| m_psi/H_inf (transition-only baseline) | Sec. V (labelled baseline) | `dmg['m_star_powerlaw']` |
| lambda_fs anchor | abstract / Table 2 | `dmg['free_streaming']['lambda_fs_Mpc']` |
| lambda_fs bound margin [orders] | Sec. V | `math.log10(0.1 / dmg['free_streaming']['lambda_fs_Mpc'])` |
| m_psi/H_inf from the mode equation | Sec. V | `dmg['m_star_powerlaw']` |
| band: Delta N | Sec. V | `s['dN']` |
| band: Delta n_s | Sec. V | `s['dns']` |
| band: Delta r / r | Sec. V | `s['dr_over_r']` |
| band: g ratio | Sec. V | `s['g_ratio']` |
| g window lower edge (T=1e9 row) | Sec. V / Table 2 | `g_lo` |
| g window upper edge (T=1e8 row) | Sec. V / Table 2 | `g_hi` |
| m_psi window lower edge (T=1e9 row) | Sec. V / Table 2 | `m_lo` |
| exact-background g window, low edge (T=1e9 row x 1.48) | Sec. V | `g_lo * mult` |
| exact-background g window, high edge (T=1e8 row x 1.48) | Sec. V | `g_hi * mult` |
| exact-background m_psi window, low edge (T=1e9 row x 1.48) | Sec. V | `m_lo * mult` |
| exact-background m_psi window, high edge (T=1e8 row x 1.48) | Sec. V | `m_hi * mult` |
| dln(lambda_fs)/dln(m_psi) | Sec. V | `slope` |
| g (exact background, primary) | abstract / Sec. V | `G_EXACT` |
| m_psi (exact background, primary) | abstract / Sec. V | `M_PSI_EXACT` |
| m_psi/H_inf (exact background) | abstract / Sec. V | `M_OVER_H_EXACT` |
| condensate enhancement R = n_exact/n_avg | Sec. V / App. D0 | `pm['scan']['0.0046']['R']` |
| g_exact/g_avg (condensate effect) | Sec. V | `pm['g_shift']['g_exact_over_g_avg']` |
| transition baseline factor (n_p2/n_avg) | Sec. V / App. D0 | `1.4e-05 / pm['convergence']['m=0.0046']['avg']['base_dphase0.04']` |
| transition-shape systematic in g (sqrt of the n-space factor) | abstract / Sec. V | `pm['g_shift']['g_avg_over_paper_transition_only']` |
| Table-2 multiplier g_exact/g_transition_only | Sec. V / Table 2 | `pm['g_shift']['g_avg_over_paper_transition_only'] * pm['g_shift']['g_exact_over_g_avg']` |
| V1 anchor: p=2 reproduction at the 1e-9 level | App. D0 | `1.0 if _v1dev <= 1e-09 else 0.0` |
| massless limit (conformal invariance) | App. D0 | `max((v['n_over_H3'] for v in pm['massless_limit'].values()))` |
| unitarity drift within the printed 1e-12 bound | App. D0 | `1.0 if _drift <= 1e-12 else 0.0` |
| sigma_psiN (graviton exchange) | Sec. V (direct detection) | `oe.sigma_psiN_cm2()` |
| g at kinematic closure (m_psi = m_chi/2) | Sec. IV / Sec. V | `1.0 if 1e-05 <= g_kin <= 0.0001 else 0.0` |
| Bogoliubov exponent audit present | Sec. V | `1.0 if bog['exponent_audit'] else 0.0` |
| heavy-branch closure mass m_psi = 3.1 H_inf | Sec. V | `3.1 * H_INF` |
| heavy-branch closure coupling g = m_psi / Phi_V | Sec. V | `3.1 * H_INF / PhiV` |
| de Sitter closure g = H_inf / (2 pi Phi_V) | Sec. V | `H_INF / (2.0 * math.pi * PhiV)` |
| rho_psi at production (T_reh = 1e9 row) | Sec. V | `rho_psi` |
| rho_psi / rho_end | Sec. V | `rho_psi / RHO_END` |
| n_psi / H_inf^3 (exact background) | Sec. V | `pm['matching']['exact']['n_over_H3']` |
| n_psi / H_inf^3 (transition-only baseline) | Sec. V | `dmg['n_star_powerlaw']` |
| adiabaticity numerator m_Phi Phi_osc / Phi_V^2 | Sec. V | `0.8 * math.sqrt(2.0 * lam0)` |
| adiabaticity parameter at g_exact | Sec. V | `0.8 * math.sqrt(2.0 * lam0) / G_EXACT` |
| adiabaticity ratio light / heavy branch | Sec. V | `3.1 * H_INF / PhiV / G_EXACT` |
| heavy-branch Omega_psi at m/H = 3 (low end) | Sec. V | `omega3` |
| heavy-branch overproduction ratio | Sec. V | `omega3 / 0.265` |
| heavy-branch required T_reh | Sec. V | `treh_hi` |
| g at the T_reh = 1e10 row | Sec. V | `g10` |
| m_psi at the T_reh = 1e10 row | Sec. V | `m10` |
| lambda_fs order (abstract rounding) | abstract / Sec. V | `dmg['free_streaming']['lambda_fs_Mpc']` |
| m_chi order (decade rounding) | abstract / Secs. II-VIII | `M_CHI if M_CHI else None` |

**VI dark energy** (27 call sites)

| manuscript quantity | where | produced by |
|---|---|---|
| m_chi/H0 [orders] | Sec. VI | `math.log10(p50['m_chi'] / H0)` |
| Delta w (quantum) exponent | Sec. VI | `-math.log10(dw['quant_recomputed_H0^4/Vc'])` |
| Delta w (Ricci) exponent | Sec. VI | `-math.log10(dw['Ricci_recomputed'])` |
| overclosure bound rho_cond/V_c | Sec. VI | `dw['overclosure_bound_OmegaDM_over_OmegaL']` |
| V_c [GeV^4] | Sec. VI | `rq['constants']['V_C']` |
| rho_DM^(0) [GeV^4] | Sec. VI / App. D5c | `0.265 * rho_c` |
| V_0 / V_c hierarchy | abstract / VI / XII | `p50['V0'] / V_C` |
| radiative correction delta V_c (psi) | Sec. VI | `M_PSI_EXACT ** 4 / (16.0 * math.pi ** 2) if M_PSI_EXACT else None` |
| radiative correction delta V_c (chi) | Sec. VI | `M_CHI ** 4 / (16.0 * math.pi ** 2)` |
| tuning vs V_c (psi end) | Sec. VI | `M_PSI_EXACT ** 4 / (16.0 * math.pi ** 2) / V_C if M_PSI_EXACT else None` |
| tuning vs V_c (chi end) | Sec. VI | `M_CHI ** 4 / (16.0 * math.pi ** 2) / V_C` |
| frame factor (6 xi + 1)^2 | Sec. VI one-loop | `(6.0 * XI + 1.0) ** 2` |
| m_chi (Einstein-frame scalar mass) | Sec. VI one-loop | `M_CHI` |
| hard tadpole coefficient c = 2 rho_E^psi | Sec. VI one-loop | `C_TAD` |
| tadpole displacement phi_min | Sec. VI one-loop | `PHI_MIN` |
| Delta alpha/alpha (scenario ii, tadpole-dominated) | Sec. VI one-loop | `2.0 * PHI_MIN` |
| tuning vs V_c (chi end, Jordan frame) | Sec. VI one-loop | `(6.0 * XI + 1.0) ** 2 * M_CHI ** 4 / (16.0 * math.pi ** 2) / V_C` |
| max-bias bounce action S_E | Sec. XII item (Phi=0) | `27.0 * math.pi ** 2 * SIGMA_DW ** 4 / (2.0 * p50['V0'] ** 3)` |
| Delta w / w at the tadpole minimum | Sec. VI one-loop | `5.4e-10 * PHI_MIN ** 2` |
| rho_cond(a_reh) bound, low edge | App. D5c | `lo` |
| rho_cond(a_reh) bound, high edge | App. D5c | `hi` |
| rho_cond(a_end) = m_chi^2 M_Pl^2 / 2 | App. D5c | `0.5 * M_CHI ** 2 * oe.M_P ** 2` |
| required suppression factor, low | App. D5c | `0.5 * M_CHI ** 2 * oe.M_P ** 2 / hi` |
| required suppression factor, high | App. D5c | `0.5 * M_CHI ** 2 * oe.M_P ** 2 / lo` |
| stable-condensate overclosure vs rho_DM | App. D5c | `sc['rho_cond_a0'] / RHO_DM` |
| stable-condensate rho_cond(a0)/V_c | App. D5c | `sc['rho_cond_a0_over_Vc']` |
| V_c order (decade rounding) | Sec. VI / VIII | `V_C` |

**VIII embedding** (15 call sites)

| manuscript quantity | where | produced by |
|---|---|---|
| Delta lambda0 | Sec. VIII E | `oe.delta_lambda0(lam0)` |
| Delta xi (quartic drive) | Sec. VIII E (Eq. dxilam) | `oe.delta_xi_quartic(XI, lam0)` |
| Delta xi (Yukawa), g=1.5e-07 | Sec. VIII E (Eq. dxig) | `oe.delta_xi_yukawa(XI, g_am)` |
| Delta xi (Yukawa), g=2.3e-05 | Sec. VIII E (Eq. dxig) | `oe.delta_xi_yukawa(XI, 2.3e-05)` |
| Delta xi (Yukawa), g=1.0e-04 | Sec. VIII E (Eq. dxig) | `oe.delta_xi_yukawa(XI, 0.0001)` |
| quartic / Yukawa dominance | Sec. VIII E | `oe.dn_quartic_over_yukawa(XI, lam0, g_am)` |
| prefactor (xi - 1/6) at xi=1 | Sec. VIII E | `1.0 - 1.0 / 6.0` |
| prefactor (xi - 1/6) at xi=100 | Sec. VIII E | `100.0 - 1.0 / 6.0` |
| Delta xi(xi) at xi=1 | Sec. VIII E | `oe.delta_xi_total(1.0, lam0, oe.G_ANOM)` |
| Delta xi(xi) at xi=100 | Sec. VIII E | `oe.delta_xi_total(100.0, lam0, oe.G_ANOM)` |
| Delta xi(xi=11.1) <= 1e-6 (bound holds) | Sec. VIII E | `1.0 if dxi_tot <= 1e-06 else 0.0` |
| Coleman-Weinberg VEV shift | Sec. VIII E | `lam0 / (16.0 * math.pi ** 2)` |
| quartic VEV-shift coefficient lam0 / xi^2 | Sec. XII (field space) | `lam0 / XI ** 2` |
| 2-loop gamma_Phi | Sec. VIII E | `(lam0 / (16.0 * math.pi ** 2)) ** 2` |
| c_3 cubic term of V_E | App. A | `BETA * M_CHI ** 2 / (2.0 * oe.M_P)` |

**VII embedding** (3 call sites)

| manuscript quantity | where | produced by |
|---|---|---|
| threshold suppression (chi) | Sec. VII | `oe.threshold_suppression(p50['m_chi'])` |
| threshold suppression (psi) | Sec. VII | `oe.threshold_suppression(M_PSI_EXACT)` |
| delta lambda_PhiH (gravity-induced portal) | Sec. VII | `oe.delta_lambda_PhiH(lam0)` |

**XII discussion** (6 call sites)

| manuscript quantity | where | produced by |
|---|---|---|
| sigma_psipsi/m_psi (graviton exchange) | Sec. XII (i) | `sig_ov_m` |
| bullet-cluster margin [orders] | Sec. XII (i) | `-math.log10(sig_ov_m)` |
| Tremaine-Gunn Q | Sec. XII (ii) | `oe.tremaine_gunn_Q(M_PSI_EXACT, H_INF)` |
| spectral running alpha_s | Sec. XII (xiv) | `oe.alpha_s_attractor()` |
| Delta w quartic chain (Discussion #14) | Sec. XII (#14) | `oe.dw_quartic_ricci(lam0, XI, p50['m_chi'])` |
| N at which r = 0.01 | Sec. III (LiteBIRD) | `oe.n_at_r(0.01, XI)` |

**II model scales** (12 call sites)

| manuscript quantity | where | produced by |
|---|---|---|
| m_Phi = sqrt(2 lam0) Phi_V | Sec. II / V / VIII | `math.sqrt(2.0 * lam0) * PhiV` |
| U^(1/4) = V0^(1/4) | Sec. III / App. A | `p50['V0'] ** 0.25` |
| V_end^(1/4) | Sec. IV | `V_END ** 0.25` |
| Gamma(chi -> tt) / m_chi | Sec. II E | `(173.0 / (oe.M_P * math.sqrt(6.0 + 1.0 / XI))) ** 2 / (16.0 * math.pi)` |
| Gamma(chi -> tt) absolute | Sec. II E | `(173.0 / (oe.M_P * math.sqrt(6.0 + 1.0 / XI))) ** 2 * M_CHI / (16.0 * math.pi)` |
| V_end (absolute) | Sec. III | `V_END` |
| rho_end (absolute) | Sec. IV | `RHO_END` |
| K_end (absolute) | Sec. III | `br['slowroll']['K_over_V_end'] * V_END` |
| Lambda_J = M_Pl / xi | Sec. II E / Sec. VII | `oe.lambda_J(XI)` |
| m_chi / H_0 today | Sec. VI / App. D | `M_CHI / H0C` |
| m_chi / H at the model T_reh | App. D (quasi-static) | `M_CHI / math.sqrt(math.pi ** 2 / 30.0 * 106.75 * 210000000.0 ** 4 / (3.0 * oe.M_P ** 2))` |
| wall tension sigma_wall | Sec. II F | `4.0 / 3.0 * math.sqrt(lam0 / 2.0) * PhiV ** 3 if PhiV else None` |

**App D residual budget** (7 call sites)

| manuscript quantity | where | produced by |
|---|---|---|
| Delta A / A today (Ricci) | Sec. VI / App. D5b | `dA` |
| delta Phi / Phi_V (Ricci, today) | App. D5 | `(H0C / M_CHI) ** 2` |
| Delta w_Ricci mantissa | App. D5 / Sec. VI | `(H0C / M_CHI) ** 2` |
| Delta alpha/alpha scenario (ii) | Sec. VI | `dA` |
| Delta w quantum fluctuations | App. D5b | `H0C ** 4 / V_C` |
| domain-wall suppression e^{-3N} | Sec. II / XII | `math.exp(-3.0 * 50.7)` |
| orders below DESI 3-sigma | App. D5b | `10.0 ** math.log10(0.001 / (H0C / M_CHI) ** 2)` |

Generated by `scripts/provenance_map.py` from `scripts/verify_numerics.py` -- 152 claim call sites.
<!-- END PROVENANCE -->

## Submission packaging

A fresh source archive for the journal is
`submission/EPJC_v3_source_2026-12-17.zip`. It contains only:

- `main.tex`
- `main.pdf`
- `sn-jnl.cls`
- `sn-mathphys-num.bst`
- `figures/*.pdf`

Do not include `README.md`, `SUBMISSION_CHECKLIST.md`, `SESSION_HANDOFF.md`,
`docs/`, `archive/`, `wolfram/` (including its large debug archive), LaTeX
intermediates or other repository traces in the journal upload.
Code and numerical reproducibility are provided by the public repository
(not required inside the source zip). The cover letter may note SCOAP3
(EPJC APC = 0). The Declarations content is listed once in "Document class
and format" above. See `SUBMISSION_CHECKLIST.md` for the preflight list.

## Git

Remote: <https://github.com/huyamingc/induced-gravity-cosmology> (SSH:
`git@github.com:huyamingc/induced-gravity-cosmology.git`, branch `main`).

Normally do not commit: `scripts/.venv/`, `__pycache__/`, LaTeX intermediates,
and automatically generated `scripts/*.md`/`*.json`. The selected v3
benchmark inputs/outputs and reports (for example `chi_to_hh_check.json`,
`v3_benchmark.json`, `treh_error_band_v3.json`, `hard_tadpole_v3.json`,
`repository_layout_report.json`) are intentionally tracked with `git add -f`
so the v3 gates can be inspected from a clone. Repository notes such as
`MAINTENANCE.md` are public maintenance history but are **not** part of the
journal submission. Local-only files such as `CLAUDE.md` are also not submitted.
`.gitattributes` pins `* -text` so every platform checks out byte-exact files.
`archive/` holds the frozen v1 snapshot, v3 promotion snapshot, and the
pre-tree-factor-4 source; `docs/v3/` holds the preserved v3 working documents;
`wolfram/` is the local one-loop research area. None is part of the journal
source zip; all are kept at repository root for traceability.

## Main manuscript (v3; 2026-12-16, tree normalisation corrected 2026-12-17)

`main.tex` is now the **active v3 main manuscript** and `main.pdf` is its
59-page compiled PDF. The previous `main_v3.tex`/`main_v3.pdf` names were
promoted to `main.*`; the pre-promotion copies remain in
`archive/v3_promotion/`. The abstract, front-matter note, body and tables now
use one leading derivative-Higgs benchmark:
$N\simeq51.28$, $\lambda_0\simeq6.38\times10^{-8}$, $n_s\simeq0.9625$,
$r\simeq0.00405$, $H_{\rm inf}\simeq1.60\times10^{13}$ GeV,
$g\simeq3.20\times10^{-8}$, $m_\psi\simeq2.34\times10^{10}$ GeV and
$m_\psi/H_{\rm inf}\simeq1.46\times10^{-3}$ (with $H_{\rm inf}$ at $N=51.28$).
The earlier anomaly-channel values are quoted only where that subdominant
channel is itself discussed. Other $N$ rows of Table 1 are a sensitivity scan,
not a second benchmark. The $T_{\rm reh}$ window in Table 2 is now anchored at
the same benchmark and generated by `scripts/treh_error_band_v3.py`; the old
factor-1.48 transition-only table has been retired. The NLO caveats are
summarized in Sec. IV and the Sudakov/EFT-scheme details are in the appendix
"One-loop electroweak status". `scripts/audit_hard_tadpole_v3.py` records an
arithmetic recheck of the updated tadpole and Ricci-displacement numbers, and
the `HuCompanion` citation has been removed.

### V3 files and roles

| Role | File |
|---|---|
| active v3 manuscript | `main.tex` |
| active v3 compiled PDF | `main.pdf` (59 pages) |
| frozen v1 original | `archive/original_v1/main.tex`, `archive/original_v1/main.pdf`, `archive/original_v1/SHA256SUMS.txt` |
| v3 headline arithmetic check | `scripts/v3_verify.py` → `scripts/v3_benchmark.json`, `scripts/v3_verification_report.md` |
| v3 active-claims registry | `scripts/verify_v3_claims.py` → `scripts/v3_claims_report.json`, `scripts/v3_claims_report.md` (14 claims, 0 failures) |
| v3 regression gate | `scripts/v3_regression.py` → `scripts/v3_regression_report.md` |
| v3 derived-prose consistency gate | `scripts/audit_v3_prose.py` → `scripts/v3_prose_audit_report.md` |
| Higgs-channel width/rematch inputs | `scripts/chi_to_hh_check.py`, `scripts/rematch_after_higgs.py` (and their `.json` outputs in `scripts/`) |
| Benchmark-anchored $T_{\rm reh}$ window (Table 2) | `scripts/treh_error_band_v3.py` → `scripts/treh_error_band_v3.json`, `scripts/treh_error_band_v3.md` |
| Hard-tadpole / Ricci-displacement arithmetic recheck | `scripts/audit_hard_tadpole_v3.py` → `scripts/hard_tadpole_v3.json` |
| Linear preheating checks | `scripts/floquet_higgs_check.py`, `scripts/floquet_expanding_higgs.py` |
| Preserved v3 working documents (index: `docs/README.md`) | `docs/v3/revision_derivations_2026-12-16.md`, `docs/v3/v2_closure_status.md`, `docs/v3/revised_benchmark_v3.md`, `docs/v3/main_manual_check_2026-12-16.md` |
| Preserved v3 finalisation / remaining plans | `docs/v3/v3_finalization_plan.md`, `docs/v3/v3_remaining_plan.md`, `docs/v3/v3_vs_main_comparison.md` |
| Preserved roadmap for remaining science projects | `docs/v3/remaining_physics_roadmap.md` |
| One-loop Wolfram/FeynRules/FeynArts/FeynCalc work area | `wolfram/README.md`, `wolfram/wolfram_install_status.md`, `wolfram/results/chi_to_hh_one_loop_status.json` |
| Wolfram scripts / models / results / logs | `wolfram/scripts/`, `wolfram/models/`, `wolfram/results/`, `wolfram/logs/` |
| Invalid partial-derivative branch | `wolfram/archive/partial_derivative_invalid/` |
| Pre-tree-factor-4 source snapshot | `archive/v3_before_tree_factor4/main.tex` |

The v3 headline (provisional, leading tree-level result) is
$N\simeq51.28$, $n_s\simeq0.9625$, $r\simeq0.00405$,
$\lambda_0\simeq6.38\times10^{-8}$, $H_{\rm inf}\simeq1.60\times10^{13}\,$GeV,
$\Gamma_{\chi\to HH}\simeq35.3\,$GeV, $T_{\rm reh}\simeq5.01\times10^9\,$GeV,
$g\simeq3.20\times10^{-8}$, $m_\psi\simeq2.34\times10^{10}\,$GeV.

**Tree-level normalization (2026-12-17; corrected 16:00).** The exact
conformal factor gives $\Omega^{-2}=e^{-2\chi/f}=1-2\chi/f+\cdots$ with
$f=\MP\sqrt{6+1/\xi}$, so the interaction is
$-2g_\chi\chi|DH|^2$ (not $-g_\chi\chi|DH|^2$). For one real component
the vertex is $2i g_\chi p_1\!\cdot p_2$ and the on-shell amplitude is
$g_\chi(m_\chi^2-2m_\phi^2)$. With the $1/2$ identical-particle factor,
the four real doublet components give
$\Gamma_{\chi\to HH}=g_\chi^2m_\chi^3/(8\pi)$ (not $32\pi$).
FeynRules `ComputeWidths` with the operator coefficient $2g_\chi$ agrees.
The earlier $32\pi$ branch is retained in
`scripts/chi_to_hh_check.json` as `superseded_wrong_32pi_point`.

### V3 claim → source map

| v3 quantity | value | producing source |
|---|---:|---|
| leading $\Gamma_{\chi\to HH}$ | 35.285 GeV | `scripts/chi_to_hh_check.py` (`Gamma_HH_preferred_GeV`; formula from $\Omega^{-2}=e^{-2\chi/f}$) |
| $T_{\rm reh}$ | $5.011\times10^9$ GeV | same script, `T_reh_preferred_GeV` |
| $N$ | 51.278 | same script, interpolation of `scripts/treh_error_band.json` |
| $n_s$, $r$ | .96251, .004051 | `scripts/v3_verify.py` interpolation of the same table |
| $\lambda_0$, $H_{\rm inf}$ | $6.3808\times10^{-8}$, $1.5996\times10^{13}$ GeV | `scripts/v3_verify.py` interpolation of the same table |
| $V_0$, $m_\chi$, $U^{1/4}$ | $4.5516\times10^{63}$ GeV$^4$, $3.1755\times10^{13}$ GeV, $8.2137\times10^{15}$ GeV | `scripts/v3_verify.py` from the action formulas |
| $g$, $m_\psi$, $m_\psi/H_{\rm inf}$ | $3.2045\times10^{-8}$, $2.3420\times10^{10}$ GeV, $1.4641\times10^{-3}$ | `scripts/rematch_after_higgs.py` → `scripts/rematch_after_higgs.json`; ratio with benchmark $H_{\rm inf}$ in `scripts/v3_verify.py` |
| $n_\psi/H_{\rm inf}^3$ | $1.99\times10^{-6}$ at benchmark $H_{\rm inf}$ | `rematch_after_higgs.json: n_over_H3_at_benchmark_H` (saved-spectrum value $1.85\times10^{-6}$ uses $1.6388\times10^{13}$ GeV) |
| dilution, $H_{\rm reh}$, residual density | $5.11\times10^{-92}$, $35.3$ GeV, $8.36\times10^{-29}$ GeV$^4$ | `cosmo_model.py`; independently rechecked by `scripts/audit_v3_prose.py`; the alternative $N=51.28$ dilution is $5.37\times10^{-92}$ |
| $T_{\rm reh}$ window and its anchor | $T=5.011\times10^9$ GeV row; $g\propto T_{\rm reh}^{-1/2}$ | `scripts/treh_error_band_v3.py` → `scripts/treh_error_band_v3.json` |
| isocurvature energy fraction | $6.040\times10^{-14}$ | `scripts/v3_verify.py` leading stochastic-spectator estimate |
| Minkowski Floquet band (preliminary) | $\kappa\simeq0.4$–$0.7$, $\mu\simeq0.13$–$0.22\,m_\chi$ | `scripts/floquet_higgs_check.py`; harmonic approximation, not an absence/presence proof |
| actual-background short window | 0.57–1.25 over 4.5 e-folds ($\approx1.4$ oscillations), no monotonic growth | `scripts/floquet_expanding_higgs.py`; too short to exclude resonance; non-perturbative reheating remains open |

`scripts/v3_benchmark.json` stores the computed headline values;
`scripts/v3_verification_report.md` is the readable output. The estimates not
above remain in the preserved derivation log (`docs/v3/revision_derivations_2026-12-16.md`).

### Reproducing the v3 headline

```powershell
python scripts\chi_to_hh_check.py
python scripts\rematch_after_higgs.py
python scripts\v3_verify.py
python scripts\verify_v3_claims.py
python scripts\v3_regression.py
python scripts\audit_v3_prose.py
python scripts\audit_repository_layout.py
pdflatex -interaction=nonstopmode -halt-on-error main.tex
pdflatex -interaction=nonstopmode -halt-on-error main.tex
```

`v3_verify.py` recomputes the headline from the saved
`scripts/treh_error_band.json` and `scripts/rematch_after_higgs.json` and
asserts that the v3 abstract quotes it. `verify_v3_claims.py` checks the
14 active v3 headline/derived claims against the source artefacts, with
rounding-level tolerances. `v3_regression.py` additionally
recomputes the fixed-point and rematch residuals, checks the Table 1 new row,
and rejects superseded one-pass values. `audit_v3_prose.py` covers the derived
numbers and stale prose that the 14-headline registry does not cover: dilution,
$H_{\rm reh}$/GW scale, $V_{\rm end}/K_{\rm end}$, the $n_s$ window, the
anomaly-channel $N$ shift, tadpole displacement, Tremaine--Gunn estimate,
$\rho_\psi$ and its density ratios, appendix cross-reference labels,
README normalization, legacy entry-point wording, the graviton-pair
clarification, tadpole scale dependence, the residual-motion bound, and the
Floquet/anomaly/$\lambda_{\rm self}$ wording. All listed active
checks must pass.

### What is *not* certified

- `run_all.py`/the 152 registered claims and the other submission audits were
  written for the **frozen original** now at `archive/original_v1/main.tex`;
  they are not the active v3 certification gate.
- The v3 numbers use the leading four-real-component $\chi\to HH$ width and a
  rematch of the saved exact-homogeneous spectrum. The $\mathcal O(g^2)$
  gauge/thermal width, a fresh mode integration, and the 3D preheating/lattice
  calculation remain open. The 4.5 e-fold linear scan does not establish the
  absence of derivative-Higgs parametric resonance; the perturbative $T_{\rm reh}$
  is the conditional branch pending that calculation.
- A one-loop check was started on 2026-12-17. An earlier intermediate model
  used ordinary rather than covariant derivatives in the dimension-five
  operator, so its gauge-dependent amplitudes (including the formerly quoted
  provisional numbers) are invalid and archived under
  `wolfram/archive/partial_derivative_invalid/`. The corrected-derivative
  simplified model (`chiSM.fr`) has 13 topology blocks / 208 particle-level
  diagrams and 41 one-loop 1PI vertex diagrams in Feynman gauge. **It still
  uses the old coupling normalization** (`-g_chi chi |DH|^2` with
  `gchi=1/(M_P sqrt(6+1/xi))` in `SMchi_FA.pars`), not the corrected
  `-2 g_chi chi |DH|^2`. Its amplitudes may therefore be used only for
  ratios (such as the finite-part/renormalization diagnostics); no absolute
  NLO normalization may be quoted until the model is regenerated with `2*gchi`.
  Only the trial `chiSM_ff.fr` has the coefficient `2*gchi`. The full
  conformal-factor theory also has induced chi-fermion
  couplings; a trial model adding the linear (1-g_chi chi) Yukawa factor has
  505 particle-level diagrams and 257 noWF (1PI-candidate) diagrams. After
  correcting an evaluation-order bug, the 216 extra fermionic diagrams
  contribute only at the ~1e-12 relative level to the 2Re correction.
  No gauge-invariant on-shell NLO width has been closed. A pure-EFT hybrid
  scheme (MSbar g_chi and chi-ff coefficient, on-shell external fields,
  mu0=m_chi with g_chi(mu0) as input) is written in
  `wolfram/results/eft_scheme_rg_2026_12_17.md`, with the dimension-5 UV
  matching dependence kept explicit. Details and caveats are also in
  `wolfram/results/nlo_rg_scheme_progress_2026_12_17.md`,
  `wolfram/wolfram_install_status.md` and
  `wolfram/results/chi_to_hh_one_loop_status.json`. No NLO value has been
  propagated to the headline.
- The 14 active v3 headline/derived claims are registered in
  `verify_v3_claims.py`; the old 152-claim baseline table is not replaced.
  The previous mixing of two benchmarks has been removed: the body and both
  numerical tables now use the $N\simeq51.28$ derivative-Higgs benchmark.
  The 14-claim registry remains headline-level; the detailed new numbers are
  covered by `treh_error_band_v3.json` and `hard_tadpole_v3.json` plus the
  source scripts. A separate automated table-cell audit for the v3
  sensitivity/window tables has not been built beyond the existing v3 gates.
- $V_c$'s $10^{110}$ hierarchy, the Jordan-frame cutoff, full UV cosmology and
  3D non-perturbative reheating remain open.

### One-loop / NLO work-area reading guide (2026-12-17)

`wolfram/` is a local research area (not part of the journal source zip).
The following files are the authoritative current record; all other files in
that tree are raw inputs, intermediate reductions or archived invalid
branches.

| Topic | Result / entry point |
|---|---|
| Tree-level normalization correction (factor 2, $8\pi$) | `wolfram/results/tree_normalization_audit_2026_12_17.md`, `scripts/audit_tree_normalization.py`, `scripts/tree_normalization_recheck.json` |
| Feynman-gauge 41-diagram 1PI partial amplitude and μ scan | `wolfram/results/unclosed_consistency_audit.md`, `wolfram/results/unclosed_followup_2026_12_17.md`, `wolfram/results/unclosed_followup_2_2026_12_17.md` |
| Sudakov double-log discovery and m-scan | `wolfram/results/sudakov_mscan_audit_2026_12_17.md` |
| Inclusive eikonal cancellation check | `wolfram/results/inclusive_sudakov_argument_2026_12_17.md`, `scripts/inclusive_eikonal_sum.py` |
| Single-log RG bookkeeping / H self-energy | `scripts/single_log_rg_check.py` → `scripts/single_log_rg_check.json` |
| EFT scheme + RG + UV-matching limitation | `wolfram/results/eft_scheme_rg_2026_12_17.md` |
| Full NLO status/progress log | `wolfram/results/nlo_rg_scheme_progress_2026_12_17.md`, `wolfram/wolfram_install_status.md` |
| Trial χff FeynRules model and 257-diagram evaluation | `wolfram/models/chiSM_ff.fr`, `wolfram/scripts/build_chimodel_ff.py`, `wolfram/scripts/eval_ff_nowf.wl`, `scripts/eval_ff_nowf_summary.py` |
| First Rξ attempt (ξ=2, 41 diagrams) | `scripts/xi_gauge_compare.py` → `scripts/xi_gauge_compare.json`, `wolfram/logs/eval_xi2_41.log` |
| Machine-readable status | `wolfram/results/chi_to_hh_one_loop_status.json` |

**Current scientific status:** the corrected tree-level benchmark is the only
headline-level NLO-adjacent result. NLO is not closed: there is no
gauge-invariant on-shell width, no general-Rξ/LSZ verification, and the
dimension-5 finite matching constant requires a UV completion. The extensive
`wolfram/archive/` tree (including ~470 MB of debug output), `docs/v3/`,
`archive/`, and `SESSION_HANDOFF.md` are repository traces and must not be
included in the journal source zip.
