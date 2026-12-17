from pathlib import Path
root = Path(__file__).resolve().parent
s = (root / "chiSM.fr").read_text(encoding="utf-8")
assert s.count('M$ModelName = "SMchi";') == 1
assert s.count("FeynmanGauge = True;") == 1
s = s.replace('M$ModelName = "SMchi";', 'M$ModelName = "SMchiU";', 1)
s = s.replace("FeynmanGauge = True;", "FeynmanGauge = False;", 1)
old = "Ltot := LSM + Lchi;"
new = ("(* Unitary-gauge cross-check model: the SM part drops Goldstone couplings;\n"
       "   expand the derivative extension and drop the Goldstone components too. *)\n"
       "LchiU := Block[{feynmangaugerules},\n"
       "  feynmangaugerules = If[Not[FeynmanGauge], {G0|GP|GPbar -> 0}, {}];\n"
       "  ExpandIndices[Lchi, FlavorExpand -> {SU2D, SU2W}] /. feynmangaugerules\n"
       "];\n"
       "Ltot := LSM + LchiU;")
assert s.count(old) == 1
s = s.replace(old, new)
(root / "chiSM_unitary.fr").write_text(s, encoding="utf-8")
print("wrote", root / "chiSM_unitary.fr", len(s))
