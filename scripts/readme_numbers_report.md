# README prose-number audit

Source: `README.md`.  Values recomputed from the scripts in this directory.
A pattern that no longer matches counts as a failure: the sentence was
reworded and this audit no longer covers it.

Historical maintainer notes (if present as local `MAINTENANCE.md`) are
outside this audit; they are gitignored and not part of the submission.

| check | README says | recomputed | rel | tol | verdict |
|---|---|---|---|---|---|
| T_reh* agreement at N=50/55 | 0.092 | 0.0919198 | 8.72e-04 | 2.00e-02 | OK |
| T_reh* agreement at N=50/55 | 0.087 | 0.0873986 | 4.58e-03 | 2.00e-02 | OK |
|  | ^ background_and_reheating: first principles vs TABLE_I | | | | |
| dark-matter anchor (exact background, primary) | 1.5e-07 | 1.48281e-07 | 1.15e-02 | 5.00e-02 | OK |
| dark-matter anchor (exact background, primary) | 1.1e+11 | 1.08374e+11 | 1.48e-02 | 5.00e-02 | OK |
|  | ^ psi_mode_oscillating.json (exact background, primary) | | | | |
| T_reh band effect | 10 | 10 | 1.78e-16 | 5.00e-02 | OK |
| T_reh band effect | 0.0011 | 0.00110883 | 8.03e-03 | 5.00e-02 | OK |
| T_reh band effect | 5.5 | 5.54038 | 7.34e-03 | 5.00e-02 | OK |
|  | ^ treh_error_band.json summary | | | | |
| reverse provenance coverage | 443 | 443 | 0.00e+00 | 0.00e+00 | OK |
| reverse provenance coverage | 152 | 152 | 0.00e+00 | 0.00e+00 | OK |
| reverse provenance coverage | 0 | 0 | 0.00e+00 | 0.00e+00 | OK |
|  | ^ audit_provenance.py -> provenance_coverage.json | | | | |

- Checks run: **10**
- Failures: **0**

Runtime: this audit performs no simulation; it reads README.md and the
`.json` artefacts, so it must run after `dm_gap_closure_test.py` and
`treh_error_band.py` in `run_all.py`.

[readme audit complete]
