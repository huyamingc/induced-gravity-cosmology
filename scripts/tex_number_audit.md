# tex number audit (locked-N convention)

Target: `main.tex`

## Locked primary occurrences

| Locked value | Pattern | Count |
|---|---|---|
| lambda0 N=50 | `6\.70` | 3 |
| r N=50 | `0\.00425` | 6 |
| r_max 2sigma | `0\.0052` | 2 |
| N anomaly | `N\\simeq50\.7` | 0 |
| m_chi | `3\.25` | 0 |
| H_inf | `1\.64` | 1 |
| N band low | `45` | 6 |
| N band high | `56` | 7 |

## Old-value scan

| Pattern | Line | Context check | Verdict |
|---|---|---|---|
| attractor r at N=50 | L71 | allow | OK_NOTE |
| attractor r at N=50 | L261 | allow | OK_NOTE |
| large-field analytic lambda0 | L1173 | allow | OK_NOTE |
| large-field analytic lambda0 | L1178 | allow | OK_NOTE |
| large-field analytic lambda0 | L1189 | allow | OK_NOTE |
| wrong A5 formula value | L1178 | allow | OK_NOTE |

Statistics: OK_NOTE=6, FLAG=0

No FLAG (all old values appear in comparison/historical context, or have been removed).

## Window co-occurrence (N band vs N_max cap)

Every quote of the $n_s$ band `45--56` must sit next to the physical cap
`N_max ~= 55.6` (Appendix D), otherwise a reader of the abstract or a
table caption alone concludes that N = 56 is viable, contradicting
`N_max = 55.6` and the exclusion of N = 56, 57, 58.  For the abstract and
the tab:sens caption the cap is REQUIRED on the same block; elsewhere it
is reported as info (those lines are covered by the Appendix D argument).

| Line | Quote | Cap nearby | Requirement | Verdict |
|---|---|---|---|---|

Statistics: band quotes=0, mandatory-missing-cap=0

## Claim-level checks

| Check | Result |
|---|---|
| Abstract has no old window / old r / old fiducial | PASS |
| Definition eq:Ndef exists | PASS |
| Table tab:sens exists | PASS |
| DE calibration statement | PASS |
| Residual quintessence rejected | PASS |

## Conclusion

- Number audit: **PASS** (old values appear only in convention-comparison / appendix historical notes; every abstract/caption band quote carries the N_max cap).
- Recommendation: merge this script into `run_all.py` and re-run it after every manuscript edit.

[Audit complete]