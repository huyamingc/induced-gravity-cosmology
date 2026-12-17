# tex number audit (locked-N convention)

Target: `main.tex`

## Locked primary occurrences

| Locked value | Pattern | Count |
|---|---|---|
| lambda0 N=50 | `6\.70` | 3 |
| r N=50 | `0\.00425` | 6 |
| r_max 2sigma | `0\.0052` | 8 |
| N anomaly | `N\\simeq50\.7` | 0 |
| m_chi | `3\.25` | 0 |
| H_inf | `1\.64` | 1 |
| N band low | `45` | 19 |
| N band high | `56` | 18 |

## Old-value scan

| Pattern | Line | Context check | Verdict |
|---|---|---|---|
| attractor r at N=50 | L72 | allow | OK_NOTE |
| attractor r at N=50 | L262 | allow | OK_NOTE |
| large-field analytic lambda0 | L1160 | allow | OK_NOTE |
| large-field analytic lambda0 | L1165 | allow | OK_NOTE |
| large-field analytic lambda0 | L1176 | allow | OK_NOTE |
| wrong A5 formula value | L1165 | allow | OK_NOTE |
| old H_inf | L1313 | allow | OK_NOTE |

Statistics: OK_NOTE=7, FLAG=0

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
| L39 | `45--56` | no | required | **FLAG** |
| L281 | `45--56` | yes | optional | OK |
| L293 | `45--56` | yes | required | OK |
| L327 | `45--56` | no | optional | info |
| L329 | `45--56` | no | optional | info |
| L469 | `45--56` | no | optional | info |
| L1025 | `45--56` | yes | optional | OK |
| L1101 | `45--56` | yes | optional | OK |
| L1115 | `45--56` | yes | optional | OK |
| L1214 | `45--56` | yes | optional | OK |
| L1232 | `45--56` | yes | optional | OK |

Statistics: band quotes=11, mandatory-missing-cap=1

### Window FLAGs needing manual review/fix

- L39: band quote `45--56` without an `N_max ~= 55.6` cap in the abstract/caption block

## Claim-level checks

| Check | Result |
|---|---|
| Abstract has no old window / old r / old fiducial | PASS |
| Definition eq:Ndef exists | PASS |
| Table tab:sens exists | PASS |
| DE calibration statement | PASS |
| Residual quintessence rejected | PASS |

## Conclusion

- Number audit: **1 issue(s) found** (0 old-value FLAG(s), 1 window FLAG(s); see the FLAG lists above).
- Recommendation: merge this script into `run_all.py` and re-run it after every manuscript edit.

[Audit complete]