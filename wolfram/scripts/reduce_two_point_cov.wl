$FeynCalcStartupMessages = False;
$LoadAddOns = {"FeynArts"};
Unprotect[Commutator, Discard, MatrixSymbol];
Get["FeynCalc`"];
$FAVerbose = 0;
$Assumptions = {mh > 0, mz > 0, mw > 0, mc > 0, lam > 0, vev > 0, gchi > 0, e > 0, sw > 0, cw > 0};
Do[
  tag = Which[kk == 1, "chi", True, "hchi"];
  amps = Get["D:/work/papers/llun/wolfram/results/se_" <> tag <> "_cov_sub.wl"];
  amps = amps /. {Mchi -> mc, SMP["e"] -> e, SMP["m_H"] -> mh, SMP["m_Z"] -> mz, SMP["m_W"] -> mw};
  Print["R2P ", tag, " count=", Length[amps], " leaf=", LeafCount[amps]];
  red = ConstantArray[0, Length[amps]];
  Do[
    t0 = AbsoluteTime[];
    a = DiracSimplify[amps[[i]]];
    res = TID[a, q, ToPaVe -> True, TimeConstrained -> 300];
    red[[i]] = res;
    Print["R2P ", tag, " i=", i, " leaf=", LeafCount[res], " sec=", Round[AbsoluteTime[] - t0, 0.1]],
    {i, Length[amps]}];
  Put[red, "D:/work/papers/llun/wolfram/results/se_" <> tag <> "_cov_reduced.wl"];
  Print["R2P ", tag, " DONE"],
  {kk, 2}];
Print["R2P ALL DONE"]; Exit[0];
