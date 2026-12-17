$FeynCalcStartupMessages = False; $LoadAddOns = {"FeynArts"}; Unprotect[Commutator,Discard,MatrixSymbol]; Get["FeynCalc`"];
expl = Get["D:/work/papers/llun/wolfram/results/fc_unitary_1pi_explicit_afterlimit.wl"];
dens = DeleteDuplicates[Cases[expl, Power[a_, n_?Negative] :> Hold[a], Infinity]];
Print["UD count=", Length[dens]];
Do[Print["UD ", i, "=", InputForm[dens[[i]]]], {i, Length[dens]}];
Exit[0];

