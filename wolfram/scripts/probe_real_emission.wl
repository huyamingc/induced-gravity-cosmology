$FeynCalcStartupMessages = False;
$LoadAddOns = {"FeynArts"};
Unprotect[Commutator, Discard, MatrixSymbol];
Get["FeynCalc`"];
$FAVerbose = 0;
top = CreateTopologies[0, 1 -> 3];
pairs = {{S[1], S[1]}, {S[1], S[2]}, {S[2], S[2]}, {S[1], S[3]}, {S[2], S[3]}, {S[3], -S[3]}, {S[1], -S[3]}, {S[2], -S[3]}};
Do[
  ch = InsertFields[top, {S[100]} -> {pp[[1]], pp[[2]], vv}, InsertionLevel -> {Particles}, Model -> "SMchi_FA", GenericModel -> "SMchi_FA"];
  Print["RE2 ", pp, " , ", vv, " blocks=", Length[ch], " raw=", Length[CreateFeynAmp[ch, PreFactor -> 1, Truncated -> True]]],
  {pp, pairs}, {vv, {V[2], V[3], V[1]}}];
Exit[0];
