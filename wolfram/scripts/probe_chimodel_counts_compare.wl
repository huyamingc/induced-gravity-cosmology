$FeynCalcStartupMessages = False;
$LoadAddOns = {"FeynArts"};
Unprotect[Commutator, Discard, MatrixSymbol];
Get["FeynCalc`"];
$FAVerbose = 0;
Do[
  top1 = CreateTopologies[1, 1 -> 2];
  d1 = InsertFields[top1, {S[100]} -> {S[1], S[1]}, InsertionLevel -> {Particles}, Model -> mdl, GenericModel -> mdl];
  top1nw = CreateTopologies[1, 1 -> 2, ExcludeTopologies -> {WFCorrections}];
  dnw = InsertFields[top1nw, {S[100]} -> {S[1], S[1]}, InsertionLevel -> {Particles}, Model -> mdl, GenericModel -> mdl];
  Print["FFC2 model=", mdl, " toplevel=", Length[d1], " graphsAll=", Length[Cases[d1, _FeynmanGraph, Infinity]], " graphsNoWF=", Length[Cases[dnw, _FeynmanGraph, Infinity]]],
  {mdl, {"SMchi_FA", "SMchiFF_FA"}}];
Print["FFC2 DONE"]; Exit[0];
