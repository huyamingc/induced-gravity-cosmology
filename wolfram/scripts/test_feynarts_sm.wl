$FeynCalcStartupMessages = False;
$LoadAddOns = {"FeynArts"};
Unprotect[Commutator, Discard, MatrixSymbol];
Get["FeynCalc`"];
$FAVerbose = 3;
Print["SM ACTIVE VERSION=", FeynArts`$FeynArtsVersion];
top0 = FeynArts`CreateTopologies[0, 1 -> 2];
diagsSM = FeynArts`InsertFields[top0, {FeynArts`S[1]} -> {FeynArts`S[1], FeynArts`S[1]},
   InsertionLevel -> {FeynArts`Particles}, Model -> "SM", GenericModel -> "Lorentz"];
Print["SM diags head=", Head[diagsSM], " len=", Length[diagsSM]];
Print["SM diags=", InputForm[diagsSM]];
Print["SM TEST DONE"];
Exit[0];
