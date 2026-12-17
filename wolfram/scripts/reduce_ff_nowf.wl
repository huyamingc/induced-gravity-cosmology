$FeynCalcStartupMessages = False;
$LoadAddOns = {"FeynArts"};
Unprotect[Commutator, Discard, MatrixSymbol];
Get["FeynCalc`"];
$FAVerbose = 0;
$Assumptions = {mh > 0, mz > 0, mw > 0, mc > 0, lam > 0, vev > 0, gchi > 0, e > 0, sw > 0, cw > 0};
bounds = {188, 5, 32, 32};
Do[
  amps = Get["D:/work/papers/llun/wolfram/results/fc_ff_top" <> ToString[kk] <> "_sub.wl"];
  amps = amps /. {Mchi -> mc, SMP["e"] -> e, SMP["m_H"] -> mh, SMP["m_Z"] -> mz, SMP["m_W"] -> mw};
  Print["RF count top=", kk, " n=", Length[amps], " leaf=", LeafCount[amps]];
  red = ConstantArray[0, Length[amps]];
  Do[
    t0 = AbsoluteTime[];
    a = DiracSimplify[amps[[i]]];
    res = TID[a, q, ToPaVe -> True, TimeConstrained -> 300];
    red[[i]] = res;
    Print["RF top=", kk, " i=", i, " leaf=", LeafCount[res], " sec=", Round[AbsoluteTime[] - t0, 0.1]],
    {i, Length[amps]}];
  Put[red, "D:/work/papers/llun/wolfram/results/fc_ff_top" <> ToString[kk] <> "_reduced.wl"];
  Print["RF top=", kk, " DONE"],
  {kk, Length[bounds]}];
Print["RF ALL DONE"];
Exit[0];
