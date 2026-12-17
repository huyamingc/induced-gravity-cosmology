$FeynRulesPath = "C:/Users/64687/AppData/Roaming/WolframEngine/Applications/FeynRules";
Get["FeynRules`"];
SetDirectory["D:/work/papers/llun/wolfram/models"];
LoadModel["chiSM_ff.fr"];
Print["FFPROBE loaded model"];
Print["FFPROBE LchiYuk leaf=", LeafCount[LchiYuk], " free chi=", !FreeQ[LchiYuk, chi]];
CheckModel[Ltot];
Print["FFPROBE CheckModel done"];
Exit[0];
