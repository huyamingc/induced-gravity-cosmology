Print["before-load"];
Unprotect[ChoiceDialog];
ChoiceDialog[__] := True;
Protect[ChoiceDialog];
$LoadFeynArts = True;
Get["FeynCalc`"];
Print["after-load"];
Print["FeynArtsDirectory=", $FeynArtsDirectory];
Print["FeynCalcVersion=", $FeynCalcVersion];
