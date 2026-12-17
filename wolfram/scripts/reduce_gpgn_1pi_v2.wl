$FeynCalcStartupMessages = False;
$LoadAddOns = {"FeynArts"};
Unprotect[Commutator, Discard, MatrixSymbol];
Get["FeynCalc`"];
$FAVerbose = 0;
amps = Get["D:/work/papers/llun/wolfram/results/gpgn_1pi_sub_v2.wl"];
amps = amps /. {Mchi -> mc, SMP["e"] -> e, SMP["m_H"] -> mh, SMP["m_Z"] -> mz, SMP["m_W"] -> mw};
Print["RGP2 count=", Length[amps], " leafcounts=", LeafCount /@ amps];
$Assumptions = {mh > 0, mz > 0, mw > 0, mc > 0, lam > 0, vev > 0, gchi > 0, e > 0, sw > 0, cw > 0};
red = ConstantArray[0, Length[amps]];
Do[
  t0 = AbsoluteTime[];
  a = DiracSimplify[amps[[i]]];
  Print["RGP2 i=", i, " after DiracSimplify leaf=", LeafCount[a], " sec=", Round[AbsoluteTime[] - t0, 0.1]];
  t0 = AbsoluteTime[];
  res = TID[a, q, ToPaVe -> True, TimeConstrained -> 300];
  Print["RGP2 i=", i, " after TID leaf=", LeafCount[res], " sec=", Round[AbsoluteTime[] - t0, 0.1], " head=", Short[Head[res], 5]];
  red[[i]] = res;
  Put[red, "D:/work/papers/llun/wolfram/results/gpgn_1pi_reduced_partial_v2.wl"];
  , {i, Length[amps]}];
Put[red, "D:/work/papers/llun/wolfram/results/gpgn_1pi_reduced_v2.wl"];
Print["RGP2 DONE"]; Exit[0];

