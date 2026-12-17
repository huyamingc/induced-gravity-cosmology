$FeynCalcStartupMessages = False;
$LoadAddOns = {"FeynArts"};
Unprotect[Commutator, Discard, MatrixSymbol];
Get["FeynCalc`"];
$FAVerbose = 0;
initDiag = InsertFields[CreateTopologies[0, 1 -> 2], {S[100]} -> {S[1], S[1]}, InsertionLevel -> {Particles}, Model -> "SMchi_FA", GenericModel -> "SMchi_FA"];
Print["CF init model done couplings=", Length[M$FACouplings]];
raw = Get["D:/work/papers/llun/wolfram/results/smchi_diags1_feynamp.wl"];
items = List @@ raw;
bounds = {26, 5, 5, 5, 2, 5, 5, 22, 39, 22, 39, 17, 16};
pos = 1;
Do[
  subraw = Head[raw] @@ Take[items, {pos, pos + bounds[[kk]] - 1}];
  pos = pos + bounds[[kk]];
  subraw = subraw /. M$FACouplings;
  nsum = Count[subraw, _SumOver, Infinity];
  subraw = subraw /. SumOver[Index[Colour, _], 3] -> 3;
  Print["CF top ", kk, " n=", Length[subraw], " sumOverBefore=", nsum,
    " sumOverAfter=", Count[subraw, _SumOver, Infinity]];
  conv = FCFAConvert[subraw, IncomingMomenta -> {p}, OutgoingMomenta -> {k1, k2},
     LoopMomenta -> {q}, ChangeDimension -> D, Contract -> True, List -> True,
     DropSumOver -> True, SMP -> True, UndoChiralSplittings -> True];
  conv = conv /. FCGV[x_] :> Symbol[x] /. {SMP["m_H"] -> mh, SMP["m_Z"] -> mz, SMP["m_W"] -> mw};
  Put[conv, "D:/work/papers/llun/wolfram/results/fc_lo_top" <> ToString[kk] <> "_sub_cf.wl"];
  Print["CF top ", kk, " DONE count=", Length[conv], " LeafCount=", LeafCount[conv]],
  {kk, Length[bounds]}
];
Print["CF ALL DONE"];
Exit[0];
