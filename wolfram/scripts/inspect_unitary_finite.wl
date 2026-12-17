$FeynCalcStartupMessages = False; $LoadAddOns = {"FeynArts"}; Unprotect[Commutator,Discard,MatrixSymbol]; Get["FeynCalc`"];
ser = Get["D:/work/papers/llun/wolfram/unitary_1pi_finite_symbolic.wl"];
Print["IUF leaf=", LeafCount[ser], " epsFree=", FreeQ[ser, eps], " Dfree=", FreeQ[ser, D]];
Print["IUF eps cases=", Short[Cases[ser, eps, Infinity], 8]];
Print["IUF short=", Short[ser, 15]];
Exit[0];
