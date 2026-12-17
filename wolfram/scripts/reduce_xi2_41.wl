$FeynCalcStartupMessages = False;
$LoadAddOns = {"FeynArts"};
Unprotect[Commutator, Discard, MatrixSymbol];
Get["FeynCalc`"];
$FAVerbose = 0;
amps = Get["D:/work/papers/llun/wolfram/results/fc_lo_41_xi2_sub.wl"];
amps = amps /. {Mchi -> mc, SMP["e"] -> e, SMP["m_H"] -> mh, SMP["m_Z"] -> mz, SMP["m_W"] -> mw};
Print["RX2 count=", Length[amps], " leafcounts=", LeafCount /@ amps];
$Assumptions = {mh > 0, mz > 0, mw > 0, mc > 0, lam > 0, vev > 0, gchi > 0, e > 0, sw > 0, cw > 0};
red = ConstantArray[0, Length[amps]];
Do[
  t0 = AbsoluteTime[];
  a = DiracSimplify[amps[[i]]];
  res = TID[a, q, ToPaVe -> True, TimeConstrained -> 300];
  red[[i]] = res;
  Print["RX2 i=", i, " leaf=", LeafCount[res], " sec=", Round[AbsoluteTime[] - t0, 0.1]],
  {i, Length[amps]}];
Put[red, "D:/work/papers/llun/wolfram/results/fc_lo_41_xi2_reduced.wl"];
Print["RX2 DONE"]; Exit[0];
