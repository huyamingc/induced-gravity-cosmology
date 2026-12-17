$FeynCalcStartupMessages = False;
$LoadAddOns = {"FeynArts"};
Unprotect[Commutator, Discard, MatrixSymbol];
Get["FeynCalc`"];
Print["PFF FeynArtsDirectory=", $FeynArtsDirectory];
Print["PFF files=", FileExistsQ[FileNameJoin[{$FeynArtsDirectory, "Models", "SMchiFF_FA.mod"}]], " ", FileExistsQ[FileNameJoin[{$FeynArtsDirectory, "Models", "SMchiFF_FA.gen"}]]];
FAPatch[PatchModelsOnly -> True, Quiet -> False];
Print["PFF patched"];
Exit[0];
