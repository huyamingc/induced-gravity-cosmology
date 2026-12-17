$FeynCalcStartupMessages = False;
$LoadAddOns = {"FeynArts"};
Unprotect[Commutator, Discard, MatrixSymbol];
Get["FeynCalc`"];
$FAVerbose = 0;
expl = Get["D:/work/papers/llun/wolfram/results/fc_unitary_1pi_explicit_afterlimit.wl"];
Print["RUC count=", Length[expl], " leaf=", LeafCount[expl]];
rules = {
  Power[Pair[Momentum[a_, D], Momentum[a_, D]] - m_, -1] :> FAD[{a, Sqrt[m]}],
  Power[m_ - Pair[Momentum[a_, D], Momentum[a_, D]], -1] :> -FAD[{a, Sqrt[m]}]
};
amps = expl /. rules /. {Mchi -> mc, SMP["e"] -> e, SMP["m_H"] -> mh, SMP["m_Z"] -> mz, SMP["m_W"] -> mw};
left = Cases[amps, Power[den_, -1] /; !FreeQ[den, Pair], Infinity];
Print["RUC leftover pair denominators=", Length[left]];
If[left =!= {}, Print["RUC sample=", InputForm[Take[DeleteDuplicates[left], UpTo[3]]]]];
red = ConstantArray[0, Length[amps]];
Do[
  t0 = AbsoluteTime[];
  a = DiracSimplify[amps[[i]]];
  Print["RUC i=", i, " Dirac leaf=", LeafCount[a]];
  r = TID[a, q, ToPaVe -> True, TimeConstrained -> 300];
  Print["RUC i=", i, " TID leaf=", LeafCount[r], " sec=", Round[AbsoluteTime[] - t0, 0.1], " head=", Short[Head[r], 5]];
  red[[i]] = r;
  Put[red, "D:/work/papers/llun/wolfram/results/fc_unitary_1pi_reduced_partial.wl"];
  , {i, Length[amps]}];
Put[red, "D:/work/papers/llun/wolfram/results/fc_unitary_1pi_reduced.wl"];
Print["RUC DONE"]; Exit[0];
