$FeynRulesPath = "C:/Users/64687/AppData/Roaming/WolframEngine/Applications/FeynRules";
Get["FeynRules`"];
SetDirectory["D:/work/papers/llun/review_workspace"];
LoadModel["chiSM_unitary2.fr"];
Print["UT2 loaded name=", M$ModelName, " FeynmanGauge=", FeynmanGauge];
Exit[0];
