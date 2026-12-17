Print["before-load"];
$LoadFeynArts = True;
Get["FeynCalc`"];
Print["after-fc-load"];
Print["FeynArtsDirectory=", $FeynArtsDirectory];
Print["FeynArts loaded: ", $FeynArtsDirectory =!= $Failed];
