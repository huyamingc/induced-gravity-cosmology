lt = Install["D:/work/papers/llun/wolfram/vendor/looptools/LoopTools.exe"];
LoopTools`SetMudim[(3.189168931427785*^13)^2]; Print["BH mudim=", LoopTools`GetMudim[]];
Print["BH B0(chi H H)=", LoopTools`B0[1.0170798473184241*^27, 15625.0, 15625.0]];
Print["BH B0(chi Z Z)=", LoopTools`B0[1.0170798473184241*^27, 8315.178393760001, 8315.178393760001]];
Print["BH B0(chi W W)=", LoopTools`B0[1.0170798473184241*^27, 6371.9284088904105, 6371.9284088904105]];
Print["BH A0(h)=", LoopTools`A0[15625.0], " A0(W)=", LoopTools`A0[6371.9284088904105]];
Uninstall[lt]; Exit[0];
