$FeynCalcStartupMessages = False;
$LoadAddOns = {"FeynArts"};
Unprotect[Commutator, Discard, MatrixSymbol];
Get["FeynCalc`"];
$FAVerbose = 0;
Print["VAL2 FeynCalc=", $FeynCalcVersion, " FeynArts=", FeynArts`$FeynArtsVersion];
Print["VAL2 model files exist=", FileExistsQ[FileNameJoin[{$FeynArtsDirectory, "Models", "SMchi_FA.mod"}]], " ", FileExistsQ[FileNameJoin[{$FeynArtsDirectory, "Models", "SMchi_FA.gen"}]]];

top0 = CreateTopologies[0, 1 -> 2];
diags0 = InsertFields[top0, {S[100]} -> {S[1], S[1]}, InsertionLevel -> {Particles}, Model -> "SMchi_FA", GenericModel -> "SMchi_FA"];
Print["VAL2 tree diagrams=", Length[diags0]];
Print["VAL2 tree amp inputform=", InputForm[CreateFeynAmp[diags0, PreFactor -> 1, Truncated -> True]]];

diags0g = InsertFields[top0, {S[100]} -> {S[2], S[2]}, InsertionLevel -> {Particles}, Model -> "SMchi_FA", GenericModel -> "SMchi_FA"];
Print["VAL2 G0G0 tree diagrams=", Length[diags0g]];
Print["VAL2 G0G0 tree amp inputform=", InputForm[CreateFeynAmp[diags0g, PreFactor -> 1, Truncated -> True]]];

diags0p = InsertFields[top0, {S[100]} -> {S[3], -S[3]}, InsertionLevel -> {Particles}, Model -> "SMchi_FA", GenericModel -> "SMchi_FA"];
Print["VAL2 GPGPbar tree diagrams=", Length[diags0p]];
Print["VAL2 GPGPbar tree amp inputform=", InputForm[CreateFeynAmp[diags0p, PreFactor -> 1, Truncated -> True]]];

Print["VAL2 BEGIN one-loop topology insertion"];
Timing[
 diags1 = InsertFields[CreateTopologies[1, 1 -> 2], {S[100]} -> {S[1], S[1]},
    InsertionLevel -> {Particles}, Model -> "SMchi_FA", GenericModel -> "SMchi_FA"];
];
Print["VAL2 one-loop diagrams=", Length[diags1]];
Print["VAL2 one-loop classes=", Tally[First /@ Cases[diags1, _FeynmanGraph, Infinity]]];
Print["VAL2 DONE"];
Exit[0];
