$FeynRulesPath = "C:/Users/64687/AppData/Roaming/WolframEngine/Applications/FeynRules";
Get["FeynRules`"];
SetDirectory["D:/work/papers/llun/wolfram/models"];
LoadModel["chiSM.fr"];
Print["FRCT loaded model"];
Lct = OnShellRenormalization[Ltot];
Print["FRCT returned Head=", Head[Lct], " leaf=", LeafCount[Lct]];
Put[Lct, "D:/work/papers/llun/wolfram/results/feynrules_onshell_counterterms.wl"];
Print["FRCT DONE"]; Exit[0];
