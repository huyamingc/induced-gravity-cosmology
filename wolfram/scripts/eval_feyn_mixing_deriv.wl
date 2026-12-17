$FeynCalcStartupMessages = False;
$LoadAddOns = {"FeynArts"};
Unprotect[Commutator, Discard, MatrixSymbol];
Get["FeynCalc`"];
$FAVerbose = 0;
red = Get["D:/work/papers/llun/wolfram/results/fc_feyn_se_hg0_reduced.wl"];
Print["FMD len=", Length[red], " nonzero=", Count[red, _?(# =!= 0 &)]];
tot = Total[red] /. {Pair[Momentum[p, D], Momentum[p, D]] -> s};
tot = tot /. {cw^2 + sw^2 -> 1} /. D -> 4 - 2*eps;
der = D[tot, s];
Print["FMD der leaf=", LeafCount[der], " heads=", Union[Head /@ Cases[der, _[__], Infinity]]];
vals = {mh -> 125.0, mw -> 79.82435974619784, mz -> 91.1876, e -> 0.31345100004952897, sw -> 0.4834243823203631, cw -> 0.8753861242778386, lam -> 0.12886689630821133, vev -> 246.22056907348596, gchi -> 1.6641373800114891*^-19, mc -> 3.189168931427785*^13, mE -> 0.000511, mMu -> 0.10566, mTau -> 1.777, mUp -> 0.00255, mCharm -> 1.27, mTop -> 172.0, mDown -> 0.00504, mStrange -> 0.101, mBottom -> 4.7};
derN = der /. vals /. s -> 15625.0;
lt = Install["D:/work/papers/llun/wolfram/vendor/looptools/LoopTools.exe"];
LoopTools`SetDelta[0];
Do[
  LoopTools`SetMudim[mu^2];
  pave = DeleteDuplicates[Cases[derN, f_[__] /; MemberQ[{FeynCalc`A0, FeynCalc`B0, FeynCalc`DB0}, f], Infinity]];
  rules = (Which[Head[#] === FeynCalc`A0, # -> LoopTools`A0 @@ (List @@ #), Head[#] === FeynCalc`B0, # -> (1/eps + LoopTools`B0 @@ (List @@ #)), Head[#] === FeynCalc`DB0, # -> LoopTools`DB0 @@ (List @@ #), True, # -> #] & /@ pave);
  expr = (2*Pi)^(-D) * (derN /. rules) /. D -> 4 - 2*eps;
  ser = Series[expr, {eps, 0, 0}] // Normal;
  Print["FMD mu=", mu, " npave=", Length[pave], " pole=", InputForm[Coefficient[ser, eps, -1]], " finite=", InputForm[Coefficient[ser, eps, 0]]],
  {mu, {125.0, 3.189168931427785*^13}}];
Print["FMD DONE"]; Uninstall[lt]; Exit[0];
