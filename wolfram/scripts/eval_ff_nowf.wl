$FeynCalcStartupMessages = False;
$LoadAddOns = {"FeynArts"};
Unprotect[Commutator, Discard, MatrixSymbol];
Get["FeynCalc`"];
$FAVerbose = 0;
mc = 3.189168931427785*^13; mh = 125.0; mw = 79.82435974619784; mz = 91.1876;
e = 0.31345100004952897; sw = 0.4834243823203631; cw = 0.8753861242778386;
lam = 0.12886689630821133; vev = 246.22056907348596; gchi = 1.6641373800114891*^-19;
ylDiag = {2.9350233942354686*^-6, 0.0006068778313794906, 0.010206529494239586};
yuDiag = {0.000014646398542662322, 0.007294480842816136, 0.987913940916831};
ydDiag = {0.000028948175943144353, 0.000580112256003488, 0.026995322804122708};
yuk = Join[
  Flatten@Table[If[i == j, yl[i, j] -> ylDiag[[i]], yl[i, j] -> 0], {i, 3}, {j, 3}],
  Flatten@Table[If[i == j, yu[i, j] -> yuDiag[[i]], yu[i, j] -> 0], {i, 3}, {j, 3}],
  Flatten@Table[If[i == j, yd[i, j] -> ydDiag[[i]], yd[i, j] -> 0], {i, 3}, {j, 3}]
];
massrules = {
  SMP["m_u"] -> 0.00255, SMP["m_c"] -> 1.27, SMP["m_t"] -> 172.0,
  SMP["m_d"] -> 0.00504, SMP["m_s"] -> 0.101, SMP["m_b"] -> 4.7,
  Me -> 0.000511, MMU -> 0.10566, MTA -> 1.777, Mchi -> mc
};
kin = {Pair[Momentum[k1, D], Momentum[k1, D]] -> mh^2,
  Pair[Momentum[k2, D], Momentum[k2, D]] -> mh^2,
  Pair[Momentum[k1, D], Momentum[k2, D]] -> (mc^2 - 2*mh^2)/2};
bounds = {188, 5, 32, 32};
(* IMPORTANT: load/replace the FeynCalc PV expressions BEFORE installing
   LoopTools.  If LoopTools is already loaded, unqualified B0 in the saved
   file can resolve to LoopTools`B0, so the FeynCalc`B0 replacement below
   misses it and the 1/eps pole is evaluated incorrectly. *)
redKlist = Table[
   ((Get["D:/work/papers/llun/wolfram/results/fc_ff_top" <> ToString[kk] <> "_reduced.wl"] /. kin) /.
       {cw^2 + sw^2 -> 1} /. massrules /. yuk) /. D -> 4 - 2*eps,
   {kk, Length[bounds]}];
lt = Install["D:/work/papers/llun/wolfram/vendor/looptools/LoopTools.exe"];
LoopTools`SetMudim[mc^2];
LoopTools`SetDelta[0];
Print["EFF tree=", InputForm[I*gchi*(mc^2 - 2*mh^2)/2]];
Do[
  redK = redKlist[[kk]];
  bsum = 0;
  Do[
    tot = redK[[ii]];
    pave = DeleteDuplicates[Cases[tot, f_[__] /; MemberQ[{FeynCalc`A0, FeynCalc`B0, FeynCalc`C0}, f], Infinity]];
    rules = (Switch[Head[#],
         FeynCalc`A0, # -> (#[[1]]/eps + LoopTools`A0[#[[1]]]),
         FeynCalc`B0, # -> (1/eps + LoopTools`B0[Sequence @@ (List @@ #)]),
         FeynCalc`C0, # -> LoopTools`C0[Sequence @@ (List @@ #)],
         _, # -> #] & /@ pave);
    uu = (2*Pi)^(-D) * (tot /. rules) /. D -> 4 - 2*eps;
    ss = Series[uu, {eps, 0, 0}] // Normal;
    po = Coefficient[ss, eps, -1]; fi = Coefficient[ss, eps, 0];
    bsum = bsum + fi;
    Print["EFF b=", kk, " i=", ii, " pole=", InputForm[po], " finite=", InputForm[fi]],
    {ii, Length[redK]}];
  Print["EFF BSUM b=", kk, " sum=", InputForm[bsum]],
  {kk, Length[bounds]}];
Print["EFF DONE"];
Uninstall[lt];
Exit[0];
