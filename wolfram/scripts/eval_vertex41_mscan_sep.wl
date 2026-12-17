$FeynCalcStartupMessages = False;
$LoadAddOns = {"FeynArts"};
Unprotect[Commutator, Discard, MatrixSymbol];
Get["FeynCalc`"];
$FAVerbose = 0;
mc = 3.189168931427785*^13; mh = 125.0; mw0 = 79.82435974619784; mz0 = 91.1876;
e = 0.31345100004952897; sw = 0.4834243823203631; cw = 0.8753861242778386;
lam = 0.12886689630821133; vev = 246.22056907348596; gchi = 1.6641373800114891*^-19;
red = Get["D:/work/papers/llun/wolfram/results/fc_lo_41_1pi_reduced.wl"];
kin = {Pair[Momentum[k1, D], Momentum[k1, D]] -> mh^2, Pair[Momentum[k2, D], Momentum[k2, D]] -> mh^2, Pair[Momentum[k1, D], Momentum[k2, D]] -> (mc^2 - 2*mh^2)/2};
lt = Install["D:/work/papers/llun/wolfram/vendor/looptools/LoopTools.exe"];
LoopTools`SetDelta[0];
LoopTools`SetMudim[mc^2];
evalnow[mwv_, mzv_] := Module[{mw = mwv, mz = mzv, tot, pave, rules, ss, fi},
  tot = (Total[red] /. kin) /. {cw^2 + sw^2 -> 1} /. D -> 4 - 2*eps;
  pave = DeleteDuplicates[Cases[tot, f_[__] /; MemberQ[{FeynCalc`A0, FeynCalc`B0, FeynCalc`C0}, f], Infinity]];
  rules = (Switch[Head[#], FeynCalc`A0, # -> (#[[1]]/eps + LoopTools`A0[#[[1]]]), FeynCalc`B0, # -> (1/eps + LoopTools`B0 @@ (List @@ #)), FeynCalc`C0, # -> LoopTools`C0 @@ (List @@ #), _, # -> #] & /@ pave);
  ss = Series[(2*Pi)^(-D) (tot /. rules) /. D -> 4 - 2*eps, {eps, 0, 0}] // Normal;
  fi = Coefficient[ss, eps, 0];
  Return[{fi, fi/(I*gchi*(mc^2 - 2*mh^2)/2)}];
];
Do[
  out = evalnow[sc*mw0, mz0];
  Print["MS41S mode=W sc=", sc, " ratio=", InputForm[out[[2]]], " finite=", InputForm[out[[1]]]],
  {sc, {1, 2, 10, 100}}];
Do[
  out = evalnow[mw0, sc*mz0];
  Print["MS41S mode=Z sc=", sc, " ratio=", InputForm[out[[2]]], " finite=", InputForm[out[[1]]]],
  {sc, {1, 2, 10, 100}}];
Print["MS41S DONE"]; Uninstall[lt]; Exit[0];
