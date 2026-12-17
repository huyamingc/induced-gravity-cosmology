$FeynCalcStartupMessages = False; $LoadAddOns = {"FeynArts"}; Unprotect[Commutator,Discard,MatrixSymbol]; Get["FeynCalc`"];
tog = Get["D:/work/papers/llun/wolfram/unitary_1pi_total_together_symbolic.wl"];
vals = {mc -> 31891689314277.85, mh -> 125.0, mw -> 79.82435974619784, mz -> 91.1876, e -> 0.31345100004952897, sw -> 0.4834243823203631, cw -> 0.8753861242778386, lam -> 0.12886689630821133, vev -> 246.22056907348596, gchi -> 1.6641373800114891*^-19};
pav = Union[Cases[tog, f_[__] /; MemberQ[{FeynCalc`A0, FeynCalc`B0, FeynCalc`C0}, f], Infinity]];
Do[
 c = Coefficient[tog, pav[[i]], 1];
 cn = N[c /. vals, 30];
 Print["LC ", i, " pav=", InputForm[pav[[i]]], " coeff=", InputForm[cn], " abs=", N[Abs[cn],10]],
 {i, Length[pav]}];
Exit[0];
