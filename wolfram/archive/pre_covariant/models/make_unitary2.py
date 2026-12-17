from pathlib import Path
root = Path(__file__).resolve().parent
s = (root / "chiSM.fr").read_text(encoding="utf-8")
s = s.replace('M$ModelName = "SMchi";', 'M$ModelName = "SMchiU2";', 1)
s = s.replace("FeynmanGauge = True;", "FeynmanGauge = False;", 1)
(root / "chiSM_unitary2.fr").write_text(s, encoding="utf-8")
print("ok", len(s))
