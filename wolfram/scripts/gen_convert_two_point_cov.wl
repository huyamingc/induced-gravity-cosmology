$FeynCalcStartupMessages = False;
$LoadAddOns = {"FeynArts"};
Unprotect[Commutator, Discard, MatrixSymbol];
Get["FeynCalc`"];
$FAVerbose = 0;
top = CreateTopologies[1, 1 -> 1, ExcludeTopologies -> {Tadpoles}];
Do[
  If[kk == 1,
    diag = InsertFields[top, {S[100]} -> {S[100]}, InsertionLevel -> {Particles}, Model -> "SMchi_FA", GenericModel -> "SMchi_FA"];
    tag = "chi",
    diag = InsertFields[top, {S[1]} -> {S[100]}, InsertionLevel -> {Particles}, Model -> "SMchi_FA", GenericModel -> "SMchi_FA"];
    tag = "hchi"
  ];
  raw = CreateFeynAmp[diag, PreFactor -> 1, Truncated -> True];
  Print["2P ", tag, " rawlen=", Length[raw]];
  raw = raw /. M$FACouplings;
  Print["2P ", tag, " SumOver before=", Count[raw, _SumOver, Infinity]];
  raw = raw /. SumOver[Index[Colour, _], 3] -> 3;
  conv = FCFAConvert[raw, IncomingMomenta -> {p}, OutgoingMomenta -> {p}, LoopMomenta -> {q}, ChangeDimension -> D, Contract -> True, List -> True, DropSumOver -> True, SMP -> True, UndoChiralSplittings -> True];
  conv = conv /. FCGV[x_] :> Symbol[x] /. {SMP["m_H"] -> mh, SMP["m_Z"] -> mz, SMP["m_W"] -> mw};
  Print["2P ", tag, " conv count=", Length[conv], " leaf=", LeafCount[conv]];
  Put[conv, "D:/work/papers/llun/wolfram/results/se_" <> tag <> "_cov_sub.wl"],
  {kk, 2}];
Print["2P GEN DONE"];
Exit[0];
