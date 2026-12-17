$FeynCalcStartupMessages = False;
$LoadAddOns = {"FeynArts"};
Unprotect[Commutator, Discard, MatrixSymbol];
Get["FeynCalc`"];
$FAVerbose = 0;
red = Get["D:/work/papers/llun/wolfram/results/se_h_cov_reduced.wl"];
ylDiag = {2.9350233942354686*^-6, 0.0006068778313794906, 0.010206529494239586};
yuDiag = {0.000014646398542662322, 0.007294480842816136, 0.987913940916831};
ydDiag = {0.000028948175943144353, 0.000580112256003488, 0.026995322804122708};
yuk = Join[
  Flatten@Table[If[i == j, yl[i, j] -> ylDiag[[i]], yl[i, j] -> 0], {i, 3}, {j, 3}],
  Flatten@Table[If[i == j, yu[i, j] -> yuDiag[[i]], yu[i, j] -> 0], {i, 3}, {j, 3}],
  Flatten@Table[If[i == j, yd[i, j] -> ydDiag[[i]], yd[i, j] -> 0], {i, 3}, {j, 3}]
];
sub = red /. {
   SMP["m_u"] -> mUp, SMP["m_c"] -> mCharm, SMP["m_t"] -> mTop,
   SMP["m_d"] -> mDown, SMP["m_s"] -> mStrange, SMP["m_b"] -> mBottom,
   SMP["e"] -> e, SMP["m_H"] -> mh, SMP["m_Z"] -> mz, SMP["m_W"] -> mw,
   Mchi -> mc, Me -> mE, MMU -> mMu, MTA -> mTau} /. yuk;
sub = sub /. {Pair[Momentum[p, D], Momentum[p, D]] -> s};
sub = sub /. {cw^2 + sw^2 -> 1};
tot = Together[Total[sub]];
Print["SD2 total leaf=", LeafCount[tot]];
tot = tot /. D -> 4 - 2*eps;
der = D[tot, s];
Print["SD2 der leaf=", LeafCount[der]];
Print["SD2 der heads=", Union[Head /@ Cases[der, _[__], Infinity]]];
Print["SD2 DB0=", Count[der, _DB0, Infinity], " B0=", Count[der, _B0, Infinity]];
vals = {mh -> 125.0, mz -> 91.1876, mw -> 79.82435974619784, e -> 0.31345100004952897,
   sw -> 0.4834243823203631, cw -> 0.8753861242778386, lam -> 0.12886689630821133,
   vev -> 246.22056907348596, gchi -> 1.6641373800114891*^-19, mc -> 3.189168931427785*^13,
   mE -> 0.000511, mMu -> 0.10566, mTau -> 1.777, mUp -> 0.00255, mCharm -> 1.27,
   mTop -> 172.0, mDown -> 0.00504, mStrange -> 0.101, mBottom -> 4.7};
derN = der /. vals /. s -> 15625.0;
Print["SD2 s left? ", !FreeQ[derN, s]];
lt = Install["D:/work/papers/llun/wolfram/vendor/looptools/LoopTools.exe"];
Do[
  mu = Which[mm == 1, 125.0, mm == 2, 3.189168931427785*^13, True, 1.0];
  LoopTools`SetMudim[mu^2];
  LoopTools`SetDelta[0];
  pave = DeleteDuplicates[Cases[derN, f_[__] /; MemberQ[{FeynCalc`A0, FeynCalc`B0, FeynCalc`DB0}, f], Infinity]];
  rules = (Which[
       Head[#] === FeynCalc`A0, # -> LoopTools`A0 @@ (List @@ #),
       Head[#] === FeynCalc`B0, # -> (1/eps + LoopTools`B0 @@ (List @@ #)),
       Head[#] === FeynCalc`DB0, # -> LoopTools`DB0 @@ (List @@ #),
       True, # -> #] & /@ pave);
  expr = (2*Pi)^(-D) * (derN /. rules) /. D -> 4 - 2*eps;
  ser = Series[expr, {eps, 0, 0}] // Normal;
  Print["SD2 mm=", mm, " mu=", mu, " nPave=", Length[pave], " pole=", InputForm[Coefficient[ser, eps, -1]], " finite=", InputForm[Coefficient[ser, eps, 0]]];
  , {mm, 2}];
Print["SD2 DONE"];
Uninstall[lt]; Exit[0];
