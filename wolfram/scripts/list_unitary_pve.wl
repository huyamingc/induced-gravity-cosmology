$FeynCalcStartupMessages = False; $LoadAddOns = {"FeynArts"}; Unprotect[Commutator,Discard,MatrixSymbol]; Get["FeynCalc`"];
tog = Get["D:/work/papers/llun/wolfram/unitary_1pi_total_together_symbolic.wl"];
pav = Union[Cases[tog, f_[__] /; MemberQ[{FeynCalc`A0, FeynCalc`B0, FeynCalc`C0}, f], Infinity]];
Print["LU pav count=", Length[pav]];
Do[Print["LU ", i, "=", InputForm[pav[[i]]]], {i, Length[pav]}];
Exit[0];
