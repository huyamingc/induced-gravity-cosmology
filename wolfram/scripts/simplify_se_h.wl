$FeynCalcStartupMessages = False;
$LoadAddOns = {"FeynArts"};
Unprotect[Commutator, Discard, MatrixSymbol];
Get["FeynCalc`"];
$FAVerbose = 0;
red = Get["D:/work/papers/llun/wolfram/results/fc_se_h_reduced.wl"];
Print["SH nonzero=", Count[red, _?(# =!= 0 &)], " leafcounts nonzero=", Select[LeafCount /@ red, # > 1 &]];
red = red /. {Pair[Momentum[p, D], Momentum[p, D]] -> s};
red = red /. {cw^2 + sw^2 -> 1};
tot = Together[Total[red]];
Print["SH total leaf=", LeafCount[tot]];
Print["SH total short=", Short[tot, 25]];
(* Substitute the SM mass relations to reduce the expression. *)
tot2 = tot /. {mw^2 -> e^2*vev^2/(4*sw^2), mz^2 -> e^2*vev^2/(4*sw^2*cw^2), mh^2 -> 2*lam*vev^2};
tot2 = tot2 /. {cw^2 -> 1 - sw^2};
Print["SH after SM relations short=", Short[Together[tot2], 25]];
Put[tot, "D:/work/papers/llun/wolfram/results/fc_se_h_total_s.wl"];
Print["SH DONE"];
Exit[0];
