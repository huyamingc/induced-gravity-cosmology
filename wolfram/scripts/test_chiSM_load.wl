$FeynRulesPath = "C:/Users/64687/AppData/Roaming/WolframEngine/Applications/FeynRules";
Get["FeynRules`"];
SetDirectory["D:/work/papers/llun/wolfram/models"];
LoadModel["chiSM.fr"];
Print["chiSM loaded. ModelName=", M$ModelName];
Print["classes=", Length[M$ClassesDescription], " parameters=", Length[M$Parameters]];
Print["chi class present: ", Members[S[100]]];
Print["Ltot head: ", Head[Ltot]];
