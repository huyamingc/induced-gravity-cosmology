from pathlib import Path

root = Path(__file__).resolve().parents[1]
src = (root / "main_v3.tex").read_text(encoding="utf-8")
repls = {
    "%% v3 working copy 2026-12-16: front matter revised to the leading derivative-Higgs benchmark.":
        "%% Main manuscript, version 3 (2026-12-17): derivative-Higgs benchmark with the corrected 32*pi tree width.",
    '%% See README.md, section "V3 working revision", and review_workspace/revision_derivations_2026-12-16.md.':
        '%% See README.md section "Main manuscript (v3)" and review_workspace/revision_derivations_2026-12-16.md.',
    "pass is pending (see the project \\texttt{README.md}, section ``V3 working revision'').":
        "pass is pending (see the project \\texttt{README.md}, section ``Main manuscript (v3)'').",
    "v3 working expression used $8\\pi$ in the denominator, overcounting this":
        "the earlier v3 draft used $8\\pi$ in the denominator, overcounting this",
}
for old, new in repls.items():
    if old not in src:
        raise SystemExit("missing replacement source: " + old[:80])
    src = src.replace(old, new)
(root / "main.tex").write_text(src, encoding="utf-8")
(root / "main.pdf").write_bytes((root / "main_v3.pdf").read_bytes())
print("promoted main_v3.tex -> main.tex; bytes", len(src.encode("utf-8")))
