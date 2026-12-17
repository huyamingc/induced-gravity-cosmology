$FeynCalcStartupMessages=False; Get["FeynCalc`"];
Print[Select[Names["FeynCalc`*"], StringContainsQ[#, "FAD" ] &]];
Print[Select[Names["FeynCalc`*"], StringContainsQ[#, "Denominator" ] &]];
Exit[0];
