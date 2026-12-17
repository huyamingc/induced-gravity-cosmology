$FeynCalcStartupMessages = False;
$LoadAddOns = {"FeynArts"};
Unprotect[Commutator, Discard, MatrixSymbol];
Get["FeynCalc`"];
$FAVerbose = 0;
tog = Get["D:/work/papers/llun/wolfram/unitary_1pi_total_together_symbolic.wl"];
Print["EUT loaded leaf=", LeafCount[tog], " pav=", Length[DeleteDuplicates[Cases[tog, f_[__] /; MemberQ[{FeynCalc`A0, FeynCalc`B0, FeynCalc`C0}, f], Infinity]]]];
vals = {mc -> 31891689314277.85, mh -> 125.0, mw -> 79.82435974619784, mz -> 91.1876,
  e -> 0.31345100004952897, sw -> 0.4834243823203631, cw -> 0.8753861242778386,
  lam -> 0.12886689630821133, vev -> 246.22056907348596, gchi -> 1.6641373800114891*^-19};
togN = tog /. vals;
Print["EUT numeric leaf=", LeafCount[togN]];
lt = Install["D:/work/papers/llun/wolfram/vendor/looptools/LoopTools.exe"];
LoopTools`SetDelta[0];
Do[
  LoopTools`SetMudim[mu^2];
  pav = DeleteDuplicates[Cases[togN, f_[__] /; MemberQ[{FeynCalc`A0, FeynCalc`B0, FeynCalc`C0}, f], Infinity]];
  rr = (Switch[Head[#], FeynCalc`A0, # -> (#[[1]]/eps + LoopTools`A0[#[[1]]]), FeynCalc`B0, # -> (1/eps + LoopTools`B0 @@ (List @@ #)), FeynCalc`C0, # -> LoopTools`C0 @@ (List @@ #), _, # -> #] & /@ pav);
  ss = Series[(2*Pi)^(-D) (togN /. rr) /. D -> 4 - 2*eps, {eps, 0, 0}] // Normal;
  Print["EUT mu=", mu, " pole=", InputForm[Coefficient[ss, eps, -1]], " finite=", InputForm[Coefficient[ss, eps, 0]], " ratio=", InputForm[Coefficient[ss, eps, 0]/(I*gchi*(mc^2 - 2*mh^2)/2) /. vals]];
  , {mu, {mc/2, mc, 2*mc} /. vals}];
Print["EUT DONE"]; Uninstall[lt]; Exit[0];
