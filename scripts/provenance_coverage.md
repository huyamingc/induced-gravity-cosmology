# Reverse provenance coverage

Every scientific magnitude of `main.tex` (a x 10^b plus bare
10^b with |b| >= 3, cross-references masked) classified by source:

| class | occurrences |
|---|---|
| CLAIM | 251 |
| TABLE | 35 |
| EXTERNAL | 58 |
| HISTORICAL | 10 |
| EXEMPT | 89 |
| UNTRACED | 0 |
| **total** | **443** |

- distinct values: **178**
- coverage: **79.9%** of occurrences outside the exemption class
- untraced (failing): **0**

Exemption table lives in `audit_provenance.py` (EXEMPT), one reason each;
external inputs, tabular cells and historical wording are classified in
code.  Registered claims: 152 call sites parsed from verify_numerics.py.

Runtime: 0.04 s