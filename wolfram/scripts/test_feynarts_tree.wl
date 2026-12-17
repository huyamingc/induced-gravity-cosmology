$FeynCalcStartupMessages = True;
$LoadAddOns = {"FeynArts"};
Unprotect[Commutator, Discard, MatrixSymbol];
Get["FeynCalc`"];
$FAVerbose = 3;
Print["TREE startup complete, contextpath=", $ContextPath];
Print["TREE FeynArts version=", FeynArts`$FeynArtsVersion];
top0 = FeynArts`CreateTopologies[0, 1 -> 2];
Print["TREE top0 head=", Head[top0], " top0=", InputForm[top0]];
Print["TREE begin InsertFields"];
diags0 = FeynArts`InsertFields[top0, {FeynArts`S[100]} -> {FeynArts`S[1], FeynArts`S[1]},
   InsertionLevel -> {FeynArts`Particles}, Model -> "SMchi_FA", GenericModel -> "SMchi_FA"];
Print["TREE diags0 head=", Head[diags0], " len=", Length[diags0]];
If[Head[diags0] =!= FeynArts`InsertionLevel && ListQ[diags0],
 Print["TREE diags0=", InputForm[diags0]];
 Print["TREE feynamp=", InputForm[FeynArts`CreateFeynAmp[diags0, PreFactor -> 1, Truncated -> True]]];
];
Print["TREE DONE"];
Exit[0];

