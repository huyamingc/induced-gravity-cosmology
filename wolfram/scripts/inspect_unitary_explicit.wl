$FeynCalcStartupMessages=False; $LoadAddOns={"FeynArts"}; Unprotect[Commutator,Discard,MatrixSymbol]; Get["FeynCalc`"];
expl=Get["D:/work/papers/llun/wolfram/results/unitary_se_h_explicit_afterlimit.wl"];
Print["ULE2=",InputForm[expl[[2]]]];
Print["ULE4=",InputForm[expl[[4]]]];
Print["ULE33=",InputForm[expl[[33]]]];
Exit[0];
