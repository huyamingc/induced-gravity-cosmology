$FeynCalcStartupMessages = False;
$LoadAddOns = {"FeynArts"};
Unprotect[Commutator, Discard, MatrixSymbol];
Get["FeynCalc`"];
$FAVerbose = 0;
initDiag = InsertFields[CreateTopologies[0, 1 -> 2], {S[100]} -> {S[1], S[1]}, InsertionLevel -> {Particles}, Model -> "SMchi_FA", GenericModel -> "SMchi_FA"];
raw = Get["D:/work/papers/llun/wolfram/results/smchi_diags1_feynamp.wl"];
items = List @@ raw;
Print["CT raw len=", Length[raw], " items=", Length[items], " take1113=", {Length[Take[items,{137,175}]], Length[Take[items,{176,192}]], Length[Take[items,{193,208}]]}];
ranges = {{137,175},{176,192},{193,208}};
Do[
  subraw = Head[raw] @@ Take[items, ranges[[j]]];
  Print["CT top ", j+10, " n=", Length[subraw]];
  subraw = subraw /. M$FACouplings;
  t0 = AbsoluteTime[];
  conv = FCFAConvert[subraw, IncomingMomenta -> {p}, OutgoingMomenta -> {k1, k2}, LoopMomenta -> {q}, ChangeDimension -> D, Contract -> True, List -> True, DropSumOver -> True, SMP -> True, UndoChiralSplittings -> True];
  conv = conv /. FCGV[x_] :> Symbol[x] /. {SMP["m_H"] -> mh, SMP["m_Z"] -> mz, SMP["m_W"] -> mw};
  Put[conv, "D:/work/papers/llun/wolfram/results/fc_lo_top" <> ToString[j+10] <> "_sub.wl"];
  Print["CT top ", j+10, " DONE count=", Length[conv], " LeafCount=", LeafCount[conv], " seconds=", Round[AbsoluteTime[] - t0, 0.1]],
  {j,3}];
Print["CT ALL DONE"]; Exit[0];
