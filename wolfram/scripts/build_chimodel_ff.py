#!/usr/bin/env python3
"""Build a trial FeynRules model with the induced chi-fermion Yukawa coupling.

Type: COMPUTE (model preprocessing)
Input: wolfram/models/chiSM.fr
Output: wolfram/models/chiSM_ff.fr

The added term is -gchi*chi*LYukawa, i.e. the SM Yukawa is multiplied by
(1 - gchi*chi) at linear order in 1/f, following the manuscript's
y_f Omega^{-2} psibar psi Htilde = y_f Omega^{-1} psibar psi H.
The Higgs-kinetic operator is set to the corrected coefficient 2*gchi.
This is a new trial model; the validated SMchi_FA model is untouched.
"""
from pathlib import Path

src = Path("wolfram/models/chiSM.fr")
dst = Path("wolfram/models/chiSM_ff.fr")
s = src.read_text(encoding="utf-8")
assert s.count('M$ModelName = "SMchi";') == 1
s = s.replace('M$ModelName = "SMchi";', 'M$ModelName = "SMchiFF";', 1)
old = "Lchi := 1/2 del[chi, mu] del[chi, mu] - 1/2 Mchi^2 chi^2 - gchi chi DC[Phibar[ii], mu] DC[Phi[ii], mu];"
new = "Lchi := 1/2 del[chi, mu] del[chi, mu] - 1/2 Mchi^2 chi^2 - 2*gchi chi DC[Phibar[ii], mu] DC[Phi[ii], mu];"
assert s.count(old) == 1
s = s.replace(old, new, 1)
oldtot = "Ltot := LSM + Lchi;"
newtot = "\n".join([
    "(* ADDED trial: induced chi-fermion Yukawa at linear order in gchi *)",
    "LchiYuk := -gchi chi LYukawa;",
    "Ltot := LSM + Lchi + LchiYuk;",
])
assert s.count(oldtot) == 1
s = s.replace(oldtot, newtot, 1)
dst.write_text(s, encoding="utf-8")
print("wrote", dst)
