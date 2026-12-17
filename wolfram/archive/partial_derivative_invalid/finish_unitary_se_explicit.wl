$FeynCalcStartupMessages = False;
$LoadAddOns = {"FeynArts"};
Unprotect[Commutator, Discard, MatrixSymbol];
Get["FeynCalc`"];
$FAVerbose = 0;
ylDiag = {2.9350233942354686*^-6, 0.0006068778313794906, 0.010206529494239586};
yuDiag = {0.000014646398542662322, 0.007294480842816136, 0.987913940916831};
ydDiag = {0.000028948175943144353, 0.000580112256003488, 0.026995322804122708};
yuk = Join[
 Flatten@Table[If[i == j, yl[i,j] -> ylDiag[[i]], yl[i,j] -> 0], {i,3}, {j,3}],
 Flatten@Table[If[i == j, yu[i,j] -> yuDiag[[i]], yu[i,j] -> 0], {i,3}, {j,3}],
 Flatten@Table[If[i == j, yd[i,j] -> ydDiag[[i]], yd[i,j] -> 0], {i,3}, {j,3}]
];
amps = Get["D:/work/papers/llun/review_workspace/unitary_se_h_explicit_afterlimit.wl"];
amps = amps /. {
   SMP["e"] -> e, SMP["m_u"] -> mUp, SMP["m_c"] -> mCharm, SMP["m_t"] -> mTop,
   SMP["m_d"] -> mDown, SMP["m_s"] -> mStrange, SMP["m_b"] -> mBottom,
   Mchi -> mc, Me -> mE, MMU -> mMu, MTA -> mTau
} /. yuk;
q2 = Pair[Momentum[q, D], Momentum[q, D]];
p2 = Pair[Momentum[p, D], Momentum[p, D]];
pq = Pair[Momentum[p, D], Momentum[q, D]];
rules = {
  Power[q2 - m_, -1] :> FAD[{Momentum[q, D], Sqrt[m]}],
  Power[m_ - q2, -1] :> -FAD[{Momentum[q, D], Sqrt[m]}],
  Power[p2 - 2*pq + q2 - m_, -1] :> FAD[{Momentum[q, D] - Momentum[p, D], Sqrt[m]}],
  Power[m_ - p2 + 2*pq - q2, -1] :> -FAD[{Momentum[q, D] - Momentum[p, D], Sqrt[m]}]
};
amps2 = amps /. rules;
left = Cases[amps2, Power[den_, -1] /; !FreeQ[den, Pair], Infinity];
Print["RUSE converted count=", Length[amps2], " leftover Pair denominators=", Length[left]];
If[left =!= {}, Print["RUSE leftover sample=", InputForm[Take[DeleteDuplicates[left], UpTo[5]]]]];
red = Get["D:/work/papers/llun/review_workspace/fc_unitary_se_h_explicit_reduced_partial.wl"];
Print["RUSE partial nonzero=", Count[red, _?(# =!= 0 &)]];
Do[
  t0 = AbsoluteTime[];
  a = DiracSimplify[amps2[[i]]];
  Print["RUSE i=", i, " Dirac leaf=", LeafCount[a], " hasFAD=", !FreeQ[a, FAD]];
  r = TID[a, q, ToPaVe -> True, TimeConstrained -> 300, UsePaVeBasis -> True];
  Print["RUSE i=", i, " TID leaf=", LeafCount[r], " sec=", Round[AbsoluteTime[] - t0, 0.1], " head=", Short[Head[r], 5]];
  red[[i]] = r;
  Put[red, "D:/work/papers/llun/review_workspace/fc_unitary_se_h_explicit_reduced_partial.wl"];
  , {i, 33, 34}];
Put[red, "D:/work/papers/llun/review_workspace/fc_unitary_se_h_explicit_reduced.wl"];
Print["RUSE DONE"];
Exit[0];
