$FeynCalcStartupMessages = False;
$LoadAddOns = {"FeynArts"};
Unprotect[Commutator, Discard, MatrixSymbol];
Get["FeynCalc`"];
$FAVerbose = 0;
amps = Join[Get["D:/work/papers/llun/wolfram/results/fc_lo_top1_sub.wl"], Get["D:/work/papers/llun/wolfram/results/fc_lo_top4_sub.wl"]];
amps = amps /. {Mchi -> mc, SMP["e"] -> e, SMP["m_H"] -> mh, SMP["m_Z"] -> mz, SMP["m_W"] -> mw};
Print["R11 count=", Length[amps], " leafcounts=", LeafCount /@ amps];
$Assumptions = {mh > 0, mz > 0, mw > 0, mc > 0, lam > 0, vev > 0, gchi > 0, e > 0, sw > 0, cw > 0};
red = ConstantArray[0, Length[amps]];
Do[
  t0 = AbsoluteTime[];
  res = TimeConstrained[TID[amps[[i]], q, ToPaVe -> True], 600, $Aborted];
  Print["R11 i=", i, " status=", If[res === $Aborted, "ABORTED", "OK"], " seconds=", Round[AbsoluteTime[] - t0, 0.1], " leaf=", If[res === $Aborted, -1, LeafCount[res]]];
  red[[i]] = res;
  , {i, Length[amps]}];
Put[red, "D:/work/papers/llun/wolfram/results/fc_lo_11_pave_raw.wl"];
Print["R11 DONE"];
Exit[0];
