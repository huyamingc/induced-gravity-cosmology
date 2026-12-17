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
amps = Get["D:/work/papers/llun/review_workspace/fc_unitary_se_h_sub_symbolic.wl"];
(* Keep the symbolic R_xi parameters through TID; sum all diagrams before
   taking the unitary-gauge limit. *)
amps = amps /. {
   SMP["e"] -> e, SMP["m_u"] -> mUp, SMP["m_c"] -> mCharm, SMP["m_t"] -> mTop,
   SMP["m_d"] -> mDown, SMP["m_s"] -> mStrange, SMP["m_b"] -> mBottom,
   Mchi -> mc, Me -> mE, MMU -> mMu, MTA -> mTau
} /. yuk;
Print["RUSH count=", Length[amps], " leaf=", LeafCount[amps]];
red = ConstantArray[0, Length[amps]];
Do[
  t0 = AbsoluteTime[];
  a = DiracSimplify[amps[[i]]];
  Print["RUSH i=", i, " after DiracSimplify leaf=", LeafCount[a], " sec=", Round[AbsoluteTime[] - t0, 0.1]];
  t0 = AbsoluteTime[];
  r = TID[a, q, ToPaVe -> True];
  Print["RUSH i=", i, " after TID leaf=", LeafCount[r], " sec=", Round[AbsoluteTime[] - t0, 0.1], " head=", Short[Head[r], 5]];
  red[[i]] = r;
  Put[red, "D:/work/papers/llun/review_workspace/fc_unitary_se_h_reduced_partial.wl"];
  , {i, Length[amps]}];
Put[red, "D:/work/papers/llun/review_workspace/fc_unitary_se_h_reduced.wl"];
Print["RUSH DONE"];
Exit[0];
