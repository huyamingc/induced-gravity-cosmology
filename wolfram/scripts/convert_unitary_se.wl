$FeynCalcStartupMessages = False;
$LoadAddOns = {"FeynArts"};
Unprotect[Commutator, Discard, MatrixSymbol];
Get["FeynCalc`"];
$FAVerbose = 0;
gr = {FAGaugeXi[V[2]] -> Infinity, FAGaugeXi[V[3]] -> Infinity, FAGaugeXi[S[100]] -> 1};
d0 = InsertFields[CreateTopologies[0, 1 -> 2], {S[100]} -> {S[1], S[1]}, InsertionLevel -> {Particles}, Model -> "SMchiU_FA", GenericModel -> "SMchiU_FA"];
Do[
  tag = Which[kk == 1, "h", kk == 2, "chi", True, "mix"];
  raw = Get["D:/work/papers/llun/wolfram/results/unitary_se_" <> tag <> "_raw.wl"];
  Print["CUS ", tag, " raw n=", Length[raw]];
  raw = raw /. M$FACouplings;
  conv = FCFAConvert[raw, IncomingMomenta -> {p}, OutgoingMomenta -> {p}, LoopMomenta -> {q}, ChangeDimension -> D, Contract -> True, List -> True, DropSumOver -> True, SMP -> True, UndoChiralSplittings -> True];
  conv = conv /. FCGV[x_] :> Symbol[x] /. {SMP["m_H"] -> mh, SMP["m_Z"] -> mz, SMP["m_W"] -> mw};
  Put[conv, "D:/work/papers/llun/wolfram/results/fc_unitary_se_" <> tag <> "_sub.wl"];
  Print["CUS ", tag, " DONE n=", Length[conv], " leaf=", LeafCount[conv]],
  {kk, 3}
];
Print["CUS DONE"];
Exit[0];
