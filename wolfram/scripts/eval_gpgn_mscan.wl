$FeynCalcStartupMessages = False;
$LoadAddOns = {"FeynArts"};
Unprotect[Commutator, Discard, MatrixSymbol];
Get["FeynCalc`"];
$FAVerbose = 0;
mc = 3.189168931427785*^13; mh = 125.0; mw0 = 79.82435974619784; mz0 = 91.1876;
e = 0.31345100004952897; sw = 0.4834243823203631; cw = 0.8753861242778386;
lam = 0.12886689630821133; vev = 246.22056907348596; gchi = 1.6641373800114891*^-19;
red = Get["D:/work/papers/llun/wolfram/results/gpgn_1pi_reduced_v2.wl"];
lt = Install["D:/work/papers/llun/wolfram/vendor/looptools/LoopTools.exe"];
LoopTools`SetDelta[0];
LoopTools`SetMudim[mc^2];
Do[
  mw = sc*mw0; mz = sc*mz0;
  kin = {Pair[Momentum[k1, D], Momentum[k1, D]] -> mw^2, Pair[Momentum[k2, D], Momentum[k2, D]] -> mw^2, Pair[Momentum[k1, D], Momentum[k2, D]] -> (mc^2 - 2*mw^2)/2};
  redK = (red /. kin) /. {cw^2 + sw^2 -> 1} /. D -> 4 - 2*eps;
  tot = 0;
  Do[
    t = redK[[ii]];
    pave = DeleteDuplicates[Cases[t, f_[__] /; MemberQ[{FeynCalc`A0, FeynCalc`B0, FeynCalc`C0}, f], Infinity]];
    rules = (Switch[Head[#], FeynCalc`A0, # -> (#[[1]]/eps + LoopTools`A0[#[[1]]]), FeynCalc`B0, # -> (1/eps + LoopTools`B0 @@ (List @@ #)), FeynCalc`C0, # -> LoopTools`C0 @@ (List @@ #), _, # -> #] & /@ pave);
    ss = Series[(2*Pi)^(-D) (t /. rules) /. D -> 4 - 2*eps, {eps, 0, 0}] // Normal;
    tot = tot + Coefficient[ss, eps, 0],
    {ii, Length[redK]}];
  Print["GPMSC sc=", sc, " ratio=", InputForm[tot/(I*gchi*(mc^2 - 2*mw^2)/2)], " finite=", InputForm[tot]],
  {sc, {1, 2, 10, 100}}];
Print["GPMSC DONE"]; Uninstall[lt]; Exit[0];
