$FeynCalcStartupMessages = False;
$LoadAddOns = {"FeynArts"};
Unprotect[Commutator, Discard, MatrixSymbol];
Get["FeynCalc`"];
$FAVerbose = 0;
(* Numerical inputs from the FeynRules SMchi model. mc = corrected tree fixed point. *)
mc = 3.189168931427785*^13;
mh = 125.0;
mw = 79.82435974619784;
mz = 91.1876;
e = 0.31345100004952897;
sw = 0.4834243823203631;
cw = 0.8753861242778386;
lam = 0.12886689630821133;
vev = 246.22056907348596;
gchi = 1.6641373800114891*^-19;
red = Get["D:/work/papers/llun/wolfram/results/fc_lo_11_pave_raw.wl"];
kin = {Pair[Momentum[k1, D], Momentum[k1, D]] -> mh^2, Pair[Momentum[k2, D], Momentum[k2, D]] -> mh^2, Pair[Momentum[k1, D], Momentum[k2, D]] -> (mc^2 - 2*mh^2)/2};
tot = Total[red] /. kin;
tot = tot /. {cw^2 + sw^2 -> 1};
tot = tot /. D -> 4 - 2*eps;
Print["EV total leaf=", LeafCount[tot], " PaVe heads=", Tally[Head /@ Cases[tot, _[__], Infinity]]];
pave = DeleteDuplicates[Cases[tot, f_[__] /; MemberQ[{A0, B0, C0}, f], Infinity]];
Print["EV PaVe call count=", Length[pave]];
Print["EV sample=", InputForm[Take[pave, UpTo[5]]]];
(* Now install LoopTools; existing expressions retain FeynCalc`A0 etc. *)
lt = Install["D:/work/papers/llun/wolfram/vendor/looptools/LoopTools.exe"];
Print["EV LoopTools link=", Head[lt], " mudim=", LoopTools`GetMudim[], " delta=", LoopTools`GetDelta[]];
LoopTools`SetMudim[mc^2];
LoopTools`SetDelta[0];
makeRule[x_] := Switch[Head[x],
  FeynCalc`A0, x -> (x[[1]]/eps + LoopTools`A0[x[[1]]]),
  FeynCalc`B0, x -> (1/eps + LoopTools`B0[Sequence @@ (List @@ x)]),
  FeynCalc`C0, x -> LoopTools`C0[Sequence @@ (List @@ x)],
  _, (Print["EV unexpected head ", FullForm[Head[x]]]; x -> x)
];
rules = makeRule /@ pave;
Print["EV rule count=", Length[rules]];
Print["EV replacing PaVe"];
unren = tot /. rules;
Print["EV replaced, leaf=", LeafCount[unren], " remaining PaVe=", !FreeQ[unren, FeynCalc`A0 | FeynCalc`B0 | FeynCalc`C0]];
unren = (2*Pi)^(-D) * unren /. D -> 4 - 2*eps;
Print["EV with prefactor, begin Series"];
t0 = AbsoluteTime[];
ser = Series[unren, {eps, 0, 0}] // Normal;
Print["EV series done sec=", Round[AbsoluteTime[] - t0, 0.1], " leaf=", LeafCount[ser]];
Print["EV pole=", InputForm[Coefficient[ser, eps, -1]]];
Print["EV finite=", InputForm[Coefficient[ser, eps, 0]]];
Print["EV finite N=", N[Coefficient[ser, eps, 0], 12]];
Put[ser, "D:/work/papers/llun/wolfram/vertex_onshell_msbar_series.wl"];
Print["EV DONE"];
Uninstall[lt];
Exit[0];
