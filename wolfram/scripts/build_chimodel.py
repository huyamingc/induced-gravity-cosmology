from pathlib import Path

sm = Path(r"C:/Users/64687/AppData/Roaming/WolframEngine/Applications/FeynRules/Models/SM/SM.fr")
out = Path(__file__).resolve().parent / "chiSM.fr"
s = sm.read_text(encoding="utf-8")
s = s.replace('M$ModelName = "Standard Model";', 'M$ModelName = "SMchi";', 1)
add = r'''

(* ============================================================ *)
(* Minimal SM + real scalar chi extension for the one-loop study *)
(* Added in D:/work/papers/llun/wolfram/models/chiSM.fr, 2026-12-16.               *)
(* L_int = -gchi chi (d_mu H)^dagger (d^mu H),                  *)
(* gchi = 1/(MPl sqrt(6+1/xi)), mchi = 3.175538e13 GeV.         *)
(* ============================================================ *)

M$Parameters = Join[M$Parameters, {
  gchi == {
    ParameterType -> Internal,
    Value -> 1.6641373800114891*^-19,
    InteractionOrder -> {NP, 1},
    Description -> "Derivative chi-Higgs-Higgs coupling 1/(MPl sqrt(6+1/xi))"
  }
}];

M$ClassesDescription = Join[M$ClassesDescription, {
  S[100] == {
    ClassName -> chi,
    SelfConjugate -> True,
    Mass -> {Mchi, 3.17553848675467*^13},
    Width -> 0,
    PropagatorLabel -> "chi",
    PropagatorType -> D,
    PropagatorArrow -> None,
    PDG -> 9900011,
    ParticleName -> "chi",
    AntiParticleName -> "chi",
    FullName -> "chi"
  }
}];

Lchi := 1/2 del[chi, mu] del[chi, mu] - 1/2 Mchi^2 chi^2 - gchi chi DC[Phibar[ii], mu] DC[Phi[ii], mu];

Ltot := LSM + Lchi;
'''
if 'SM + real scalar chi extension' in s:
    raise SystemExit('chiSM.fr already contains extension')
out.write_text(s + add, encoding='utf-8')
print('wrote', out, 'bytes', out.stat().st_size)
