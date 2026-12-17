#!/usr/bin/env python3
"""Verify frozen original / active v3 / Wolfram work-area layout.

Type: AUDIT.
Reads the frozen v1 hashes, the active main.tex/PDF metadata, the v3 claims
gate, and the presence of the documented Wolfram work-area files. Writes
scripts/repository_layout_report.json and .md. Does not edit the manuscript.
"""
from __future__ import annotations
import hashlib
import json
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
HERE = Path(__file__).resolve().parent


def sha256(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()


def main() -> int:
    checks = []

    def check(name: str, ok: bool, detail: str = "") -> None:
        checks.append({"check": name, "ok": bool(ok), "detail": detail})

    orig = ROOT / "archive" / "original_v1"
    expected_orig = {
        "main.tex": "4e246f44231b23c924090fbc8acef8af73015ef896b6f2fd84e2a1ef895aec2b",
        "main.pdf": "e677152a2d1b481f10fdac86a87bf5e57ea5715df42bdd623e099d32325144c5",
    }
    for name, exp in expected_orig.items():
        p = orig / name
        check("frozen original " + name, p.exists() and sha256(p) == exp)

    main_tex = ROOT / "main.tex"
    main_pdf = ROOT / "main.pdf"
    text = main_tex.read_text(encoding="utf-8")
    check("active main.tex is promoted v3", "main manuscript, version 3" in text.lower())
    check("active main.tex contains corrected 8pi tree-level claim",
          "35.3" in text and r"8\pi" in text and "main_v3.tex" not in text)
    check("main.pdf exists and is nonempty", main_pdf.exists() and main_pdf.stat().st_size > 100000)
    log = (ROOT / "main.log").read_text(encoding="utf-8", errors="replace") if (ROOT / "main.log").exists() else ""
    check("active main.pdf is 59 pages", "Output written on main.pdf (59 pages" in log)
    check("old main_v3.tex removed from root", not (ROOT / "main_v3.tex").exists())
    check("pre-promotion copy archived", (ROOT / "archive" / "v3_promotion" / "main_v3.tex").exists())

    required = [
        "wolfram/README.md",
        "wolfram/models/chiSM.fr",
        "wolfram/models/chiSM_unitary.fr",
        "wolfram/models/SMchi_FA.mod",
        "wolfram/models/SMchiU_FA.mod",
        "wolfram/scripts/test_fc_tree.wl",
        "wolfram/scripts/reduce_1pi_41.wl",
        "wolfram/results/chi_to_hh_one_loop_status.json",
        "wolfram/results/fc_lo_41_1pi_reduced.wl",
        "wolfram/wolfram_install_status.md",
        "wolfram/vendor/looptools/LoopTools.exe",
        "wolfram/archive/partial_derivative_invalid",
        "SESSION_HANDOFF.md",
        "archive/original_v1/SHA256SUMS.txt",
    ]
    missing = [p for p in required if not (ROOT / p).exists()]
    check("Wolfram work-area layout", not missing, "missing=" + repr(missing))
    status = json.loads((ROOT / "wolfram/results/chi_to_hh_one_loop_status.json").read_text(encoding="utf-8"))
    check("one-loop status is honestly open", "NOT a completed" in status["status"])
    check("covariant diagram counts recorded",
          status["corrected_covariant_models"]["full_feynman_gauge"]["particle_level_one_loop_diagrams_all"] == 208 and
          status["corrected_covariant_models"]["full_feynman_gauge"]["one_loop_1PI_vertex_diagrams"] == 41)
    readme = (ROOT / "README.md").read_text(encoding="utf-8")
    for key in ("archive/original_v1/main.tex", "wolfram/README.md",
                "Main manuscript (v3", "active v3 manuscript", "SESSION_HANDOFF.md"):
        check("README documents " + key, key in readme)

    # Active v3 gates are cheap and deterministic.
    for script in ("v3_verify.py", "verify_v3_claims.py", "v3_regression.py"):
        r = subprocess.run([sys.executable, str(HERE / script)], cwd=str(ROOT),
                           stdout=subprocess.DEVNULL, stderr=subprocess.PIPE)
        check("active gate " + script, r.returncode == 0,
              r.stderr.decode("utf-8", "replace")[-300:])

    out = {"checks": checks, "all_passed": all(c["ok"] for c in checks),
           "n_checks": len(checks), "n_failed": sum(not c["ok"] for c in checks)}
    (HERE / "repository_layout_report.json").write_text(
        json.dumps(out, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    lines = ["# Repository layout audit", "",
             f"Checks: {out['n_checks']}, failures: {out['n_failed']}.", "",
             "| check | status | detail |", "|---|---|---|"]
    for c in checks:
        lines.append(f"| {c['check']} | {'OK' if c['ok'] else 'FAIL'} | {c['detail']} |")
    (HERE / "repository_layout_report.md").write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(json.dumps({"n_checks": out["n_checks"], "n_failed": out["n_failed"],
                      "all_passed": out["all_passed"]}, ensure_ascii=False))
    if not out["all_passed"]:
        for c in checks:
            if not c["ok"]:
                print("FAIL:", c)
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
