$FeynCalcStartupMessages = False; $LoadAddOns = {"FeynArts"}; Unprotect[Commutator,Discard,MatrixSymbol]; Get["FeynCalc`"];
ser = Get["D:/work/papers/llun/wolfram/unitary_1pi_finite_symbolic.wl"];
Print["EUFS leaf=", LeafCount[ser], " freeeps=", FreeQ[ser, eps]];
vals = {mc -> SetPrecision[31891689314277.85, 50], mh -> SetPrecision[125, 50], mw -> SetPrecision[79.82435974619784, 50], mz -> SetPrecision[91.1876, 50], e -> SetPrecision[0.31345100004952897, 50], sw -> SetPrecision[0.4834243823203631, 50], cw -> SetPrecision[0.8753861242778386, 50], lam -> SetPrecision[0.12886689630821133, 50], vev -> SetPrecision[246.22056907348596, 50], gchi -> SetPrecision[1.6641373800114891*^-19, 50]};
serN = N[ser /. vals, 45];
lt = Install["D:/work/papers/llun/wolfram/vendor/looptools/LoopTools.exe"];
LoopTools`SetDelta[0];
Do[
  LoopTools`SetMudim[SetPrecision[mu^2, 50]];
  rep = {A0f[a_] :> SetPrecision[LoopTools`A0[a], 50], B0f[a__] :> SetPrecision[LoopTools`B0[a], 50], C0f[a__] :> SetPrecision[LoopTools`C0[a], 50]};
  val = N[serN /. rep, 40];
  Print["EUFS mu=", mu, " val=", InputForm[val], " ratio=", InputForm[val/(I*gchi*(mc^2 - 2*mh^2)/2) /. vals]];
  , {mu, {mc/2, mc, 2*mc} /. vals}];
Print["EUFS DONE"]; Uninstall[lt]; Exit[0];
