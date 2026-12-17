# v3 working documents (preserved from review_workspace)

These eight documents were preserved during the 2026-12-17 repository cleanup.
They previously lived in `review_workspace/`; all other review-workspace
scripts, old logs, page images and intermediate snapshots were removed as
obsolete. **The active manuscript and headline numbers are in
[`../main.tex`](../main.tex) and [`../README.md`](../README.md).** Several of the
documents below predate the final tree-level factor-2 correction and contain
explicit superseded-value notes; use them only as history/derivation audit.

| File | Purpose |
|---|---|
| [`revision_derivations_2026-12-16.md`](revision_derivations_2026-12-16.md) | Main v3 revision derivation log (the basis of the revised inflation, reheating and DM benchmark). |
| [`main_manual_check_2026-12-16.md`](main_manual_check_2026-12-16.md) | Pre-v3 manual read-through and consistency spot-check. |
| [`v2_closure_status.md`](v2_closure_status.md) | v2 closure status summary (superseded benchmark values flagged inside). |
| [`revised_benchmark_v3.md`](revised_benchmark_v3.md) | v3 benchmark draft (superseded values flagged inside). |
| [`v3_finalization_plan.md`](v3_finalization_plan.md) | v3 finalisation plan and execution record. |
| [`v3_remaining_plan.md`](v3_remaining_plan.md) | v3 remaining-items plan and regression log. |
| [`remaining_physics_roadmap.md`](remaining_physics_roadmap.md) | Roadmap for the remaining science projects (pre-NLO-work snapshot). |
| [`v3_vs_main_comparison.md`](v3_vs_main_comparison.md) | Original-vs-v3 comparison audit (historical snapshot). |

Related preserved snapshots:

- `../archive/original_v1/` — frozen original manuscript (v1), with SHA-256.
- `../archive/v3_promotion/` — v3 snapshot immediately before promotion to root;
  required by `scripts/audit_repository_layout.py`.
- `../archive/v3_before_tree_factor4/main.tex` — source snapshot before the
  erroneous 32π step; cited by the tree-normalization audit as the state that
  already had the correct 8π formula.

Two extra files at this level record the v1→v3 comparison:

- [`v1_to_v3_change_review.md`](v1_to_v3_change_review.md) — narrative
  comparison and reasonableness assessment (2026-12-17).
- [`v1_to_v3_unified.diff`](v1_to_v3_unified.diff) — mechanical unified diff
  (frozen v1 `archive/original_v1/main.tex` → current `main.tex`).

The now-current NLO/Sudakov/RG/scheme records remain under
[`../wolfram/results/`](../wolfram/results/) and are indexed in
[`../README.md`](../README.md).
