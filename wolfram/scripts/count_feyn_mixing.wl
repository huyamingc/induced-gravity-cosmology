$FeynCalcStartupMessages = False; $LoadAddOns = {"FeynArts"}; Unprotect[Commutator,Discard,MatrixSymbol]; Get["FeynCalc`"]; $FAVerbose = 0;
d0=InsertFields[CreateTopologies[0,1->2],{S[100]}->{S[1],S[1]},InsertionLevel->{Particles},Model->"SMchi_FA",GenericModel->"SMchi_FA"];
top=CreateTopologies[1,1->1,ExcludeTopologies->{Tadpoles}];
dm=InsertFields[top,{S[1]}->{S[2]},InsertionLevel->{Particles},Model->"SMchi_FA",GenericModel->"SMchi_FA"];
rm=CreateFeynAmp[dm,PreFactor->1,Truncated->True];
Print["FM blocks=",Length[dm]," raw=",Length[rm]];
Put[rm,"D:/work/papers/llun/wolfram/results/feyn_se_hg0_raw.wl"];
Print["FM DONE"]; Exit[0];
