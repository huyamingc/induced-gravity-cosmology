FAFeynAmpList[Process -> {{S[100], FourMomentum[Incoming, 1], Mchi, {}}} -> 
    {{S[1], FourMomentum[Outgoing, 1], FCGV["MH"], {}}, 
     {S[1], FourMomentum[Outgoing, 2], FCGV["MH"], {}}}, 
  Model -> {"SMchiU_FA"}, GenericModel -> {"SMchiU_FA"}, 
  AmplitudeLevel -> {Particles}, ExcludeParticles -> {}, 
  ExcludeFieldPoints -> {}, LastSelections -> {}][
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 1, Number == 1], 
  Integral[FourMomentum[Internal, 1]], 
  -(gc2^2*gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MH"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MH"]], 
     FAPropagatorDenominator[FourMomentum[Internal, 1] - 
       FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MH"]]]*
    FAScalarProduct[-FourMomentum[Internal, 1], FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 2, Number == 2], 
  Integral[FourMomentum[Internal, 1]], 
  -(gc3^3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MH"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
      Mchi*Sqrt[FAGaugeXi[S[100]]]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
       FourMomentum[Outgoing, 2], FCGV["MH"]]]*
    FAScalarProduct[-FourMomentum[Internal, 1], FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]]*
    FAScalarProduct[FourMomentum[Internal, 1], -FourMomentum[Outgoing, 1]]*
    FAScalarProduct[-FourMomentum[Outgoing, 2], -FourMomentum[Internal, 1] + 
      FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 1, Number == 3], 
  Integral[FourMomentum[Internal, 1]], 
  -3*gc3*lam*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MH"]], FAPropagatorDenominator[
     FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
      FourMomentum[Outgoing, 2], FCGV["MH"]]]*
   FAScalarProduct[-FourMomentum[Internal, 1], FourMomentum[Internal, 1] - 
     FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]]]]
