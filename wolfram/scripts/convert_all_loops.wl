$FeynCalcStartupMessages = False;
$LoadAddOns = {"FeynArts"};
Unprotect[Commutator, Discard, MatrixSymbol];
Get["FeynCalc`"];
$FAVerbose = 0;
initDiag = InsertFields[CreateTopologies[0, 1 -> 2], {S[100]} -> {S[1], S[1]}, InsertionLevel -> {Particles}, Model -> "SMchi_FA", GenericModel -> "SMchi_FA"];
Print["CA init model done couplings=", Length[M$FACouplings]];
raw = Get["D:/work/papers/llun/wolfram/results/smchi_diags1_feynamp.wl"];
items = List @@ raw;
bounds = {26, 5, 5, 5, 2, 5, 5, 22, 39, 22, 39, 17, 16};
pos = 1;
Do[
  subraw = Head[raw] @@ Take[items, {pos, pos + bounds[[kk]] - 1}];
  pos = pos + bounds[[kk]];
  Print["CA top ", kk, " n=", Length[subraw], " begin ", DateString[]];
  subraw = subraw /. M$FACouplings;
  t0 = AbsoluteTime[];
  conv = FCFAConvert[subraw, IncomingMomenta -> {p}, OutgoingMomenta -> {k1, k2}, LoopMomenta -> {q}, ChangeDimension -> D, Contract -> True, List -> True, DropSumOver -> True, SMP -> True, UndoChiralSplittings -> True];
  conv = conv /. FCGV[x_] :> Symbol[x] /. {SMP["m_H"] -> mh, SMP["m_Z"] -> mz, SMP["m_W"] -> mw};
  Put[conv, "D:/work/papers/llun/wolfram/results/fc_lo_top" <> ToString[kk] <> "_sub.wl"];
  Print["CA top ", kk, " DONE count=", Length[conv], " LeafCount=", LeafCount[conv], " seconds=", Round[AbsoluteTime[] - t0, 0.1]],
  {kk, Length[bounds]}
];
Print["CA ALL DONE"];
Exit[0];
