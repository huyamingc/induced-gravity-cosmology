from pathlib import Path
import re, shutil, sys

ROOT = Path(__file__).resolve().parents[1]
RW = ROOT / "review_workspace"
WF = ROOT / "wolfram"
CUTOFF = 1765968240  # placeholder, replaced below by explicit datetime
import datetime
CUT = datetime.datetime(2026, 12, 17, 13, 24, 0).timestamp()
DRY = "--apply" not in sys.argv

prefixes = (
    "chiSM", "SMchi_", "SMchiU_", "build_chimodel", "build_unitary_model",
    "write_feynarts", "write_unitary", "write_bosonic", "patch_smchi", "validate_smchi",
    "test_", "diagnose_chi", "analyze_smchi", "parse_fa", "smchi_", "fc_",
    "se_h_", "se_chi_", "unitary_", "feyn_se_", "generate_self", "generate_unitary",
    "convert_", "reduce_", "eval_", "inspect_", "list_scalar", "list_se", "list_unitary",
    "list_fad", "onshell_11", "normalize_uv", "uv_checks", "uv_eps", "vertex_on",
    "simplify_se", "simplify_unitary", "simplify_uv", "finish_unitary", "limit_unitary",
    "make_eval", "make_finish", "make_reduce", "make_unitary2", "debug_bounds",
    "feynrules_", "FeynCalc_install", "feyncalc_install", "feyncalc-", "FeynArts-",
    "feynrules-current", "feyncalc_", "download_wolfram", "install_feyncalc",
    "wolfram_", "one_loop_width_workpack", "chi_to_hh_one_loop_status",
    "check_feynrules_tree_width", "compare_", "count_diagrams", "count_unitary",
    "count_feyn_mixing", "print_topology", "download_wolfram",
    "chi_to_hh_amplitude_check", "one_loop_sensitivity", "sm_higgs_anomalous_dim",
)
explicit = {"test_feynrules_onshell.wl", "test_feynrules_onshell.log"}
# Files that are source scripts even if their extension/name starts like data.
script_names = {
    "build_chimodel.py", "build_unitary_model.py", "write_feynarts_model.wl",
    "write_unitary_feynarts.wl", "write_bosonic_model.wl", "patch_smchi_feynarts.wl",
    "patch_fapatch_auto.py", "validate_smchi_feynarts.wl", "validate_smchi_feynarts2.wl",
    "analyze_smchi_diagrams.wl", "parse_fa_diagrams.py", "count_diagrams_excl_wf.wl",
    "convert_all_loops.wl", "convert_1pi_41.wl", "reduce_1pi_41.wl",
    "eval_vertex41_muscan.wl", "eval_per_amp41.wl", "count_unitary_diagrams.wl",
    "convert_unitary_1pi_cov.wl", "reduce_unitary_1pi_cov.wl", "unitary_finite_series.wl",
    "eval_unitary_finite_symbolic.wl", "eval_unitary_vertex_reduced.wl",
    "eval_unitary_per_amp.wl", "simplify_unitary_total.wl", "eval_unitary_total_together.wl",
    "count_feyn_mixing.wl", "convert_reduce_feyn_mixing.wl", "eval_feyn_mixing_deriv.wl",
    "generate_selfenergies.wl", "convert_selfenergies.wl", "reduce_se_h.wl",
    "simplify_se_h.wl", "generate_unitary_selfenergies.wl", "convert_unitary_se_symbolic.wl",
    "eval_unitary_se_explicit_deriv.wl", "test_fc_tree.wl", "test_feynrules_onshell.wl",
    "check_feynrules_tree_width.wl", "chi_to_hh_amplitude_check.py",
    "convert_unitary_se.wl", "limit_unitary_se_explicit.wl", "reduce_unitary_se_explicit.wl",
    "reduce_unitary_3.wl", "eval_unitary_vertex.wl", "eval_vertex_msbar.wl",
    "eval_vertex_muscan.wl", "eval_per_amp.wl", "eval_se_h_deriv.wl",
    "make_unitary2.py", "test_unitary2.wl", "convert_unitary_1pi.wl",
    "generate_selfenergies.wl", "simplify_uv.py", "simplify_uv2.py",
    "download_wolfram_parallel.py", "patch_fapatch_auto.py", "FeynCalc_install.m",
    "inspect_41_symbols.py", "inspect_41_symbols.py",
}
data_prefixes = ("fc_", "smchi_diags1", "smchi_raw_nowf", "unitary_1pi_raw",
                 "unitary_diags1", "unitary_raw1", "unitary_se_", "feyn_se_",
                 "se_h_", "se_chi_", "unitary_1pi_finite", "unitary_1pi_total")

def is_related(n: str) -> bool:
    if n in explicit:
        return True
    if any(n.startswith(p) for p in prefixes):
        return True
    return False

for p in sorted(RW.iterdir()):
    if not p.is_file() or not is_related(p.name):
        continue
    n = p.name
    is_old = p.stat().st_mtime < CUT
    if n in {"chiSM.fr", "chiSM_unitary.fr", "SMchi_FA.mod", "SMchi_FA.gen", "SMchi_FA.pars",
             "SMchiU_FA.mod", "SMchiU_FA.gen", "SMchiU_FA.pars"}:
        dest = WF / "models" / n
    elif n in {"wolfram_install_status.md", "one_loop_width_workpack.md"}:
        dest = WF / n
    elif n in {"chi_to_hh_one_loop_status.json", "chi_to_hh_amplitude_check.json",
               "one_loop_sensitivity.json", "sm_higgs_anomalous_dim_estimate.json"}:
        dest = WF / "results" / n
    elif n.endswith(".png"):
        dest = WF / "setup" / "screenshots" / n
    elif n.endswith((".zip", ".tar.gz", ".gz")):
        dest = WF / "vendor" / "installers" / n
    elif n.startswith(("install_feyncalc", "FeynCalc_install", "feyncalc_install", "download_wolfram",
                       "patch_fapatch_auto")):
        dest = WF / "setup" / n
    elif n.startswith(("test_fc_fa_out", "test_fc_fa_err")):
        dest = WF / "archive" / "debug_outputs" / n
    elif n.startswith(("SMchi_FA_93nochi", "SMchi_FA_partialD", "SMchiU_FA_partialD",
                       "chiSM_unitary2", "make_unitary2", "test_unitary2", "write_bosonic_model")):
        dest = WF / "archive" / "pre_covariant" / "models" / n
    elif n.endswith(".log"):
        dest = (WF / "archive" / "pre_covariant" / "logs" if is_old else WF / "logs") / n
    elif n.endswith((".wl", ".json", ".txt")) and (n.startswith(data_prefixes) or n in {
            "smchi_diagrams_summary.txt", "smchi_diags1.input.txt"} or n.startswith("one_loop_sensitivity") or n.startswith("sm_higgs_anomalous")):
        dest = (WF / "archive" / "pre_covariant" / "results" if is_old else WF / "results") / n
    elif n.endswith((".wl", ".py")):
        dest = WF / "scripts" / n
    elif n.endswith(".json"):
        dest = WF / "results" / n
    elif n.endswith(".txt"):
        dest = WF / "results" / n
    else:
        dest = WF / "archive" / "pre_covariant" / n
    print(("OLD " if is_old else "NEW ") + n + " -> " + str(dest.relative_to(ROOT)))
    if not DRY:
        dest.parent.mkdir(parents=True, exist_ok=True)
        if dest.exists():
            raise SystemExit("destination exists: " + str(dest))
        shutil.move(str(p), str(dest))
if DRY:
    print("DRY RUN only")
