lt = Install["D:/work/papers/llun/wolfram/vendor/looptools/LoopTools.exe"];
Print["MU0 ", LoopTools`GetMudim[], " ", LoopTools`B0[15625.0, 172.0^2, 172.0^2], " ", LoopTools`A0[172.0^2]];
LoopTools`SetMudim[125.0^2]; Print["MU1 ", LoopTools`GetMudim[], " ", LoopTools`B0[15625.0, 172.0^2, 172.0^2], " ", LoopTools`A0[172.0^2]];
LoopTools`SetMudim[(3.18*^13)^2]; Print["MU2 ", LoopTools`GetMudim[], " ", LoopTools`B0[15625.0, 172.0^2, 172.0^2], " ", LoopTools`A0[172.0^2]];
LoopTools`ClearCache[]; Print["MU3 ", LoopTools`GetMudim[], " ", LoopTools`B0[15625.0, 172.0^2, 172.0^2], " ", LoopTools`A0[172.0^2]];
Uninstall[lt];
Exit[0];
