$FeynCalcStartupMessages = False;
$LoadAddOns = {"FeynArts"};
Unprotect[Commutator, Discard, MatrixSymbol];
Get["FeynCalc`"];
$FAVerbose = 0;
Print["VAL FeynCalc version=", $FeynCalcVersion];
Print["VAL FeynArts directory=", $FeynArtsDirectory];
Print["VAL FeynArts loaded=", Length[Select[Names["FeynArts`*"], # === "FeynArts`InsertFields" &]] > 0];
Print["VAL model files=", FileNameJoin[{$FeynArtsDirectory, "Models", "SMchi_FA.mod"}], " exists=", FileExistsQ[FileNameJoin[{$FeynArtsDirectory, "Models", "SMchi_FA.mod"}]]];

top0 = CreateTopologies[0, 1 -> 2];
diags0 = InsertFields[top0, {S[100]} -> {S[1], S[1]},
   InsertionLevel -> {Particles}, Model -> "SMchi_FA", GenericModel -> "SMchi_FA"];
Print["VAL tree diagrams=", Length[diags0]];
Print["VAL tree structure=", InputForm[diags0]];
Print["VAL tree FeynAmp=", InputForm[CreateFeynAmp[diags0, PreFactor -> 1, Truncated -> True]]];

top0g = CreateTopologies[0, 1 -> 2];
diags0g = InsertFields[top0g, {S[100]} -> {S[2], S[2]},
   InsertionLevel -> {Particles}, Model -> "SMchi_FA", GenericModel -> "SMchi_FA"];
Print["VAL G0G0 tree diagrams=", Length[diags0g]];
Print["VAL G0G0 tree FeynAmp=", InputForm[CreateFeynAmp[diags0g, PreFactor -> 1, Truncated -> True]]];

top1 = CreateTopologies[1, 1 -> 2];
Timing[
 diags1 = InsertFields[top1, {S[100]} -> {S[1], S[1]},
   InsertionLevel -> {Particles}, Model -> "SMchi_FA", GenericModel -> "SMchi_FA"];
];
Print["VAL one-loop diagrams=", Length[diags1]];
Print["VAL one-loop field content counts=", Tally[Cases[diags1, _?(Head[#] =!= List &)]]];
Print["VAL DONE"];
Quit[];
