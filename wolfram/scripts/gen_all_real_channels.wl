$FeynCalcStartupMessages = False;
$LoadAddOns = {"FeynArts"};
Unprotect[Commutator, Discard, MatrixSymbol];
Get["FeynCalc`"];
$FAVerbose = 0;
top = CreateTopologies[0, 1 -> 3];
chans = {
  {S[1], S[2], V[2]},
  {S[3], -S[3], V[2]},
  {S[3], -S[3], V[1]},
  {S[1], -S[3], V[3]},
  {S[2], -S[3], V[3]}
};
tags = {"hG0Z", "GpGmZ", "GpGmgA", "hGmWp", "G0GmWp"};
Do[
  ch = InsertFields[top, {S[100]} -> chans[[kk]], InsertionLevel -> {Particles}, Model -> "SMchi_FA", GenericModel -> "SMchi_FA"];
  raw = CreateFeynAmp[ch, PreFactor -> 1, Truncated -> True];
  Print["TREEC ", tags[[kk]], " raw=", Length[raw]];
  raw = raw /. M$FACouplings;
  conv = FCFAConvert[raw, IncomingMomenta -> {p}, OutgoingMomenta -> {k1, k2, k3}, ChangeDimension -> 4, Contract -> True, List -> True, DropSumOver -> True, SMP -> True, UndoChiralSplittings -> True];
  conv = conv /. FCGV[x_] :> Symbol[x] /. {SMP["m_H"] -> mh, SMP["m_Z"] -> mz, SMP["m_W"] -> mw};
  Print["TREEC ", tags[[kk]], " conv=", Length[conv], " leaves=", LeafCount /@ conv];
  Put[conv, "D:/work/papers/llun/wolfram/results/tree_" <> tags[[kk]] <> "_conv.wl"];
  , {kk, Length[chans]}];
Print["TREEC DONE"];
Exit[0];
