$FeynRulesPath = "C:/Users/64687/AppData/Roaming/WolframEngine/Applications/FeynRules";
Get["FeynRules`"];
SetDirectory["D:/work/papers/llun/wolfram/models"];
LoadModel["chiSM_ff.fr"];
Print["FFEXP loaded model"];
WriteFeynArtsOutput[Ltot, Output -> "D:/work/papers/llun/wolfram/models/SMchiFF_FA"];
Print["FFEXP DONE"];
Exit[0];
