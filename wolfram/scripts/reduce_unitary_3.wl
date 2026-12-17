$FeynCalcStartupMessages = False;
$LoadAddOns = {"FeynArts"};
Unprotect[Commutator, Discard, MatrixSymbol];
Get["FeynCalc`"];
$FAVerbose = 0;
conv = Get["D:/work/papers/llun/wolfram/results/fc_unitary_1pi_sub.wl"];
conv = conv /. {GaugeXi[S[100]] -> 1, Mchi -> mc, SMP["e"] -> e, SMP["m_H"] -> mh, SMP["m_Z"] -> mz, SMP["m_W"] -> mw};
red = ConstantArray[0, Length[conv]];
Do[
  a = DiracSimplify[conv[[i]]];
  r = TID[a, q, ToPaVe -> True];
  Print["RU3 i=", i, " leaf=", LeafCount[r], "=", Short[r, 12]];
  red[[i]] = r;
  , {i, Length[conv]}];
Put[red, "D:/work/papers/llun/wolfram/results/fc_unitary_1pi_reduced.wl"];
Print["RU3 DONE"]; Exit[0];
