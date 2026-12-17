$FeynCalcStartupMessages = False;
$LoadAddOns = {"FeynArts"};
Unprotect[Commutator, Discard, MatrixSymbol];
Get["FeynCalc`"];
$FAVerbose = 0;
initDiag = InsertFields[CreateTopologies[0, 1 -> 2], {S[100]} -> {S[1], S[1]}, InsertionLevel -> {Particles}, Model -> "SMchi_FA", GenericModel -> "SMchi_FA"];
Print["CS init done couplings=", Length[M$FACouplings]];
Do[
  tag = Which[kk == 1, "h", kk == 2, "chi", True, "x"];
  raw = Get["D:/work/papers/llun/wolfram/se_" <> tag <> "_raw.wl"];
  Print["CS ", tag, " raw n=", Length[raw], " begin"];
  raw = raw /. M$FACouplings;
  conv = FCFAConvert[raw, IncomingMomenta -> {p}, OutgoingMomenta -> {p}, LoopMomenta -> {q}, ChangeDimension -> D, Contract -> True, List -> True, DropSumOver -> True, SMP -> True, UndoChiralSplittings -> True];
  conv = conv /. FCGV[x_] :> Symbol[x] /. {SMP["m_H"] -> mh, SMP["m_Z"] -> mz, SMP["m_W"] -> mw};
  Put[conv, "D:/work/papers/llun/wolfram/results/fc_se_" <> tag <> "_sub.wl"];
  Print["CS ", tag, " DONE n=", Length[conv], " leaf=", LeafCount[conv]],
  {kk, 2}
];
Print["CS ALL DONE"];
Exit[0];
