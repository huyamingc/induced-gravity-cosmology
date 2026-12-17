$FeynCalcStartupMessages = False;
$LoadAddOns = {"FeynArts"};
Unprotect[Commutator, Discard, MatrixSymbol];
Get["FeynCalc`"];
$FAVerbose = 0;
mc = 3.189168931427785*^13; mh = 125.0; mw = 79.82435974619784; mz = 91.1876;
e = 0.31345100004952897; sw = 0.4834243823203631; cw = 0.8753861242778386;
lam = 0.12886689630821133; vev = 246.22056907348596; gchi = 1.6641373800114891*^-19;
vals = {mh -> 125.0, mz -> 91.1876, mw -> 79.82435974619784, e -> 0.31345100004952897,
   sw -> 0.4834243823203631, cw -> 0.8753861242778386, lam -> 0.12886689630821133,
   vev -> 246.22056907348596, gchi -> 1.6641373800114891*^-19, mc -> 3.189168931427785*^13};
lt = Install["D:/work/papers/llun/wolfram/vendor/looptools/LoopTools.exe"];
LoopTools`SetDelta[0];
(* --- thin chi self-energy derivative --- *)
redchi = Get["D:/work/papers/llun/wolfram/results/se_chi_cov_reduced.wl"];
tchi = Together[Total[redchi /. {Pair[Momentum[p, D], Momentum[p, D]] -> s} /. {cw^2 + sw^2 -> 1}]] /. D -> 4 - 2*eps;
Print["E2P chi total leaf=", LeafCount[tchi]];
dchi = D[tchi, s] /. vals /. s -> mc^2;
Do[
  LoopTools`SetMudim[mu^2];
  pave = DeleteDuplicates[Cases[dchi, f_[__] /; MemberQ[{FeynCalc`A0, FeynCalc`B0, FeynCalc`DB0}, f], Infinity]];
  rules = Which[Head[#] === FeynCalc`A0, # -> LoopTools`A0 @@ (List @@ #),
      Head[#] === FeynCalc`B0, # -> (1/eps + LoopTools`B0 @@ (List @@ #)),
      Head[#] === FeynCalc`DB0, # -> LoopTools`DB0 @@ (List @@ #), True, # -> #] & /@ pave;
  ss = Series[(2*Pi)^(-D)*(dchi /. rules) /. D -> 4 - 2*eps, {eps, 0, 0}] // Normal;
  Print["E2P chider mu=", mu, " pole=", InputForm[Coefficient[ss, eps, -1]], " finite=", InputForm[Coefficient[ss, eps, 0]]],
  {mu, {125.0, 3.189168931427785*^13}}];
(* --- H-chi mixing at p^2 = mh^2 and p^2 = mchi^2 --- *)
redmix = Get["D:/work/papers/llun/wolfram/results/se_hchi_cov_reduced.wl"];
tmix = Together[Total[redmix /. {Pair[Momentum[p, D], Momentum[p, D]] -> s} /. {cw^2 + sw^2 -> 1}]] /. D -> 4 - 2*eps;
Print["E2P hchi total leaf=", LeafCount[tmix]];
Do[
  LoopTools`SetMudim[mu^2];
  expr = tmix /. s -> ssq /. vals;
  pave = DeleteDuplicates[Cases[expr, f_[__] /; MemberQ[{FeynCalc`A0, FeynCalc`B0}, f], Infinity]];
  rules = Which[Head[#] === FeynCalc`A0, # -> LoopTools`A0 @@ (List @@ #),
      Head[#] === FeynCalc`B0, # -> (1/eps + LoopTools`B0 @@ (List @@ #)), True, # -> #] & /@ pave;
  rr = Series[(2*Pi)^(-D)*(expr /. rules) /. D -> 4 - 2*eps, {eps, 0, 0}] // Normal;
  Print["E2P hmix mu=", mu, " s=", ssq, " pole=", InputForm[Coefficient[rr, eps, -1]], " finite=", InputForm[Coefficient[rr, eps, 0]]],
  {mu, {125.0, 3.189168931427785*^13}}, {ssq, {125.0^2, (3.189168931427785*^13)^2}}];
Print["E2P DONE"];
Uninstall[lt]; Exit[0];
