$FeynCalcStartupMessages = False;
$LoadAddOns = {"FeynArts"};
Unprotect[Commutator, Discard, MatrixSymbol];
Get["FeynCalc`"];
$FAVerbose = 0;
red = Get["D:/work/papers/llun/wolfram/results/fc_unitary_se_h_reduced.wl"];
Print["USD len=", Length[red], " nonzero=", Count[red, _?(# =!= 0 &)]];
tot = Total[red] /. {Pair[Momentum[p, D], Momentum[p, D]] -> s};
tot = tot /. {cw^2 + sw^2 -> 1};
tot = tot /. D -> 4 - 2*eps;
der = D[tot, s];
Print["USD der leaf=", LeafCount[der], " xi counts=", {Count[der, xiZ, Infinity], Count[der, xiW, Infinity]}];
vals = {mh -> 125.0, mw -> 79.82435974619784, mz -> 91.1876, e -> 0.31345100004952897,
  sw -> 0.4834243823203631, cw -> 0.8753861242778386, lam -> 0.12886689630821133,
  vev -> 246.22056907348596, gchi -> 1.6641373800114891*^-19, mc -> 3.189168931427785*^13,
  mE -> 0.000511, mMu -> 0.10566, mTau -> 1.777, mUp -> 0.00255, mCharm -> 1.27,
  mTop -> 172.0, mDown -> 0.00504, mStrange -> 0.101, mBottom -> 4.7};
lt = Install["D:/work/papers/llun/wolfram/vendor/looptools/LoopTools.exe"];
LoopTools`SetDelta[0]; LoopTools`SetMudim[125.0^2];
xis = {10.0, 100.0, 1000.0, 10000.0, 1000000.0};
Do[
  dn = (der /. vals /. {xiZ -> xv, xiW -> xv}) /. s -> 15625.0;
  pav = DeleteDuplicates[Cases[dn, f_[__] /; MemberQ[{FeynCalc`A0, FeynCalc`B0, FeynCalc`DB0}, f], Infinity]];
  rr = (Switch[Head[#],
      FeynCalc`A0, # -> LoopTools`A0 @@ (List @@ #),
      FeynCalc`B0, # -> (1/eps + LoopTools`B0 @@ (List @@ #)),
      FeynCalc`DB0, # -> LoopTools`DB0 @@ (List @@ #),
      _, # -> #] & /@ pav);
  aa = (2*Pi)^(-D) * (dn /. rr) /. D -> 4 - 2*eps;
  ss = Series[aa, {eps, 0, 0}] // Normal;
  Print["USD xi=", xv, " npave=", Length[pav], " pole=", InputForm[Coefficient[ss, eps, -1]], " finite=", InputForm[Coefficient[ss, eps, 0]]];
  , {xv, xis}];
Print["USD DONE"];
Uninstall[lt];
Exit[0];
