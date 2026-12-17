FAFeynAmpList[Process -> {{S[100], FourMomentum[Incoming, 1], Mchi, {}}} -> 
    {{S[1], FourMomentum[Outgoing, 1], FCGV["MH"], {}}, 
     {S[1], FourMomentum[Outgoing, 2], FCGV["MH"], {}}}, 
  Model -> {"SMchi_FA"}, GenericModel -> {"SMchi_FA"}, 
  AmplitudeLevel -> {Particles}, ExcludeParticles -> {}, 
  ExcludeFieldPoints -> {}, LastSelections -> {}][
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 1, Number == 1], 
  Integral[FourMomentum[Internal, 1]], 
  -(gc16*gc9^2*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], Sqrt[2]*FCGV["MH"]], 
     FAPropagatorDenominator[FourMomentum[Internal, 1] - 
       FourMomentum[Outgoing, 1], Sqrt[2]*FCGV["MH"]], 
     FAPropagatorDenominator[FourMomentum[Internal, 1] - 
       FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
      Sqrt[2]*FCGV["MH"]]]*FAScalarProduct[-FourMomentum[Internal, 1], 
     FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
      FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 2, Number == 2], 
  Integral[FourMomentum[Internal, 1]], 
  -(gc12*gc7^2*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], Sqrt[2]*FCGV["MZ"]], 
     FAPropagatorDenominator[FourMomentum[Internal, 1] - 
       FourMomentum[Outgoing, 1], Sqrt[2]*FCGV["MZ"]], 
     FAPropagatorDenominator[FourMomentum[Internal, 1] - 
       FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
      Sqrt[2]*FCGV["MZ"]]]*FAScalarProduct[-FourMomentum[Internal, 1], 
     FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
      FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 3, Number == 3], 
  Integral[FourMomentum[Internal, 1]], 
  -(gc15*gc8^2*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], Sqrt[2]*FCGV["MW"]], 
     FAPropagatorDenominator[FourMomentum[Internal, 1] - 
       FourMomentum[Outgoing, 1], Sqrt[2]*FCGV["MW"]], 
     FAPropagatorDenominator[FourMomentum[Internal, 1] - 
       FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
      Sqrt[2]*FCGV["MW"]]]*FAScalarProduct[-FourMomentum[Internal, 1], 
     FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
      FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 4, Number == 4], 
  Integral[FourMomentum[Internal, 1]], 
  -(gc15*gc8^2*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], Sqrt[2]*FCGV["MW"]], 
     FAPropagatorDenominator[FourMomentum[Internal, 1] - 
       FourMomentum[Outgoing, 1], Sqrt[2]*FCGV["MW"]], 
     FAPropagatorDenominator[FourMomentum[Internal, 1] - 
       FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
      Sqrt[2]*FCGV["MW"]]]*FAScalarProduct[-FourMomentum[Internal, 1], 
     FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
      FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 5, Number == 5], 
  Integral[FourMomentum[Internal, 1]], 
  -(gc16^3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], Sqrt[2]*FCGV["MH"]], 
     FAPropagatorDenominator[FourMomentum[Internal, 1] - 
       FourMomentum[Outgoing, 1], Sqrt[2]*Mchi], FAPropagatorDenominator[
      FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
       FourMomentum[Outgoing, 2], Sqrt[2]*FCGV["MH"]]]*
    FAScalarProduct[-FourMomentum[Internal, 1], FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]]*
    FAScalarProduct[FourMomentum[Internal, 1], -FourMomentum[Outgoing, 1]]*
    FAScalarProduct[-FourMomentum[Outgoing, 2], -FourMomentum[Internal, 1] + 
      FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 1, Number == 6], 
  Integral[FourMomentum[Internal, 1]], 
  -(gc12*(gc90*FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]] + 
     gc90*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 1]])*
    (gc90*FAFourVector[FourMomentum[Internal, 1] - FourMomentum[Outgoing, 
         1] - FourMomentum[Outgoing, 2], Index[Lorentz, 2]] + 
     gc90*FAFourVector[-FourMomentum[Outgoing, 2], Index[Lorentz, 2]])*
    (FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
        Sqrt[2]*FCGV["MZ"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MZ"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], Sqrt[2]*FCGV["MZ"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
        Sqrt[2]*FCGV["MZ"]]]*FAFourVector[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1], Index[Lorentz, 1]]*
      FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
       Index[Lorentz, 2]] + FAFeynAmpDenominator[FAPropagatorDenominator[
        FourMomentum[Internal, 1], Sqrt[2]*FCGV["MZ"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], FCGV["MZ"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
         FourMomentum[Outgoing, 2], Sqrt[2]*FCGV["MZ"]]]*
      FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]])*
    FAScalarProduct[-FourMomentum[Internal, 1], FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 2, Number == 7], 
  Integral[FourMomentum[Internal, 1]], 
  -(gc15*(gc60*FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]] + 
     gc60*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 1]])*
    (gc72*FAFourVector[FourMomentum[Internal, 1] - FourMomentum[Outgoing, 
         1] - FourMomentum[Outgoing, 2], Index[Lorentz, 2]] + 
     gc72*FAFourVector[-FourMomentum[Outgoing, 2], Index[Lorentz, 2]])*
    (FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
        Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], Sqrt[2]*FCGV["MW"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
        Sqrt[2]*FCGV["MW"]]]*FAFourVector[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1], Index[Lorentz, 1]]*
      FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
       Index[Lorentz, 2]] + FAFeynAmpDenominator[FAPropagatorDenominator[
        FourMomentum[Internal, 1], Sqrt[2]*FCGV["MW"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
         FourMomentum[Outgoing, 2], Sqrt[2]*FCGV["MW"]]]*
      FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]])*
    FAScalarProduct[-FourMomentum[Internal, 1], FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 3, Number == 8], 
  Integral[FourMomentum[Internal, 1]], 
  -(gc15*(gc72*FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]] + 
     gc72*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 1]])*
    (gc60*FAFourVector[FourMomentum[Internal, 1] - FourMomentum[Outgoing, 
         1] - FourMomentum[Outgoing, 2], Index[Lorentz, 2]] + 
     gc60*FAFourVector[-FourMomentum[Outgoing, 2], Index[Lorentz, 2]])*
    (FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
        Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], Sqrt[2]*FCGV["MW"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
        Sqrt[2]*FCGV["MW"]]]*FAFourVector[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1], Index[Lorentz, 1]]*
      FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
       Index[Lorentz, 2]] + FAFeynAmpDenominator[FAPropagatorDenominator[
        FourMomentum[Internal, 1], Sqrt[2]*FCGV["MW"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
         FourMomentum[Outgoing, 2], Sqrt[2]*FCGV["MW"]]]*
      FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]])*
    FAScalarProduct[-FourMomentum[Internal, 1], FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 3, Particles == 1, Number == 9], 
  Integral[FourMomentum[Internal, 1]], 
  gc7*gc92*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
   (gc90*FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
      Index[Lorentz, 2]] + gc90*FAFourVector[-FourMomentum[Outgoing, 2], 
      Index[Lorentz, 2]])*
   (FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
       Sqrt[2]*FCGV["MZ"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
       Sqrt[2]*FCGV["MZ"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
        FourMomentum[Outgoing, 2], FCGV["MZ"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
        FourMomentum[Outgoing, 2], Sqrt[2]*FCGV["MZ"]]]*
     FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1] + 
       FourMomentum[Outgoing, 2], Index[Lorentz, 1]]*
     FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1] + 
       FourMomentum[Outgoing, 2], Index[Lorentz, 2]] + 
    FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
       Sqrt[2]*FCGV["MZ"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
       Sqrt[2]*FCGV["MZ"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
        FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 3, Particles == 2, 
   Number == 10], Integral[FourMomentum[Internal, 1]], 
  gc74*gc8*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
   (gc60*FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
      Index[Lorentz, 2]] + gc60*FAFourVector[-FourMomentum[Outgoing, 2], 
      Index[Lorentz, 2]])*
   (FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
       Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
       Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
        FourMomentum[Outgoing, 2], FCGV["MW"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
        FourMomentum[Outgoing, 2], Sqrt[2]*FCGV["MW"]]]*
     FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1] + 
       FourMomentum[Outgoing, 2], Index[Lorentz, 1]]*
     FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1] + 
       FourMomentum[Outgoing, 2], Index[Lorentz, 2]] + 
    FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
       Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
       Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
        FourMomentum[Outgoing, 2], FCGV["MW"]]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 3, Particles == 3, 
   Number == 11], Integral[FourMomentum[Internal, 1]], 
  gc62*gc8*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
   (gc72*FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
      Index[Lorentz, 2]] + gc72*FAFourVector[-FourMomentum[Outgoing, 2], 
      Index[Lorentz, 2]])*
   (FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
       Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
       Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
        FourMomentum[Outgoing, 2], FCGV["MW"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
        FourMomentum[Outgoing, 2], Sqrt[2]*FCGV["MW"]]]*
     FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1] + 
       FourMomentum[Outgoing, 2], Index[Lorentz, 1]]*
     FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1] + 
       FourMomentum[Outgoing, 2], Index[Lorentz, 2]] + 
    FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
       Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
       Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
        FourMomentum[Outgoing, 2], FCGV["MW"]]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 4, Particles == 1, 
   Number == 12], Integral[FourMomentum[Internal, 1]], 
  gc7*gc92*(gc90*FAFourVector[FourMomentum[Internal, 1] - 
       FourMomentum[Outgoing, 1], Index[Lorentz, 2]] + 
    gc90*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 2]])*
   FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1] + 
     FourMomentum[Outgoing, 2], Index[Lorentz, 1]]*
   (FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
       FCGV["MZ"]], FAPropagatorDenominator[FourMomentum[Internal, 1], 
       Sqrt[2]*FCGV["MZ"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
       Sqrt[2]*FCGV["MZ"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
        FourMomentum[Outgoing, 2], Sqrt[2]*FCGV["MZ"]]]*
     FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
     FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]] + 
    FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
       FCGV["MZ"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
        FourMomentum[Outgoing, 1], Sqrt[2]*FCGV["MZ"]], 
      FAPropagatorDenominator[FourMomentum[Internal, 1] - 
        FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
       Sqrt[2]*FCGV["MZ"]]]*FAMetricTensor[Index[Lorentz, 1], 
      Index[Lorentz, 2]])], FAFeynAmp[GraphID[Topology == 1, Generic == 4, 
   Particles == 2, Number == 13], Integral[FourMomentum[Internal, 1]], 
  gc62*gc8*(gc72*FAFourVector[FourMomentum[Internal, 1] - 
       FourMomentum[Outgoing, 1], Index[Lorentz, 2]] + 
    gc72*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 2]])*
   FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1] + 
     FourMomentum[Outgoing, 2], Index[Lorentz, 1]]*
   (FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
       FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1], 
       Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
       Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
        FourMomentum[Outgoing, 2], Sqrt[2]*FCGV["MW"]]]*
     FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
     FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]] + 
    FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
       FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
        FourMomentum[Outgoing, 1], Sqrt[2]*FCGV["MW"]], 
      FAPropagatorDenominator[FourMomentum[Internal, 1] - 
        FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
       Sqrt[2]*FCGV["MW"]]]*FAMetricTensor[Index[Lorentz, 1], 
      Index[Lorentz, 2]])], FAFeynAmp[GraphID[Topology == 1, Generic == 4, 
   Particles == 3, Number == 14], Integral[FourMomentum[Internal, 1]], 
  gc74*gc8*(gc60*FAFourVector[FourMomentum[Internal, 1] - 
       FourMomentum[Outgoing, 1], Index[Lorentz, 2]] + 
    gc60*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 2]])*
   FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1] + 
     FourMomentum[Outgoing, 2], Index[Lorentz, 1]]*
   (FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
       FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1], 
       Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
       Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
        FourMomentum[Outgoing, 2], Sqrt[2]*FCGV["MW"]]]*
     FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
     FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]] + 
    FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
       FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
        FourMomentum[Outgoing, 1], Sqrt[2]*FCGV["MW"]], 
      FAPropagatorDenominator[FourMomentum[Internal, 1] - 
        FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
       Sqrt[2]*FCGV["MW"]]]*FAMetricTensor[Index[Lorentz, 1], 
      Index[Lorentz, 2]])], FAFeynAmp[GraphID[Topology == 1, Generic == 5, 
   Particles == 1, Number == 15], Integral[FourMomentum[Internal, 1]], 
  (gc92*(cw^2 + sw^2)^2*vev*FAFourVector[-FourMomentum[Internal, 1], 
     Index[Lorentz, 1]]*(gc90*FAFourVector[-FourMomentum[Internal, 1], 
       Index[Lorentz, 3]] + gc90*FAFourVector[-FourMomentum[Outgoing, 1], 
       Index[Lorentz, 3]])*FAMetricTensor[Index[Lorentz, 2], 
     Index[Lorentz, 4]]*(FAFeynAmpDenominator[FAPropagatorDenominator[
        FourMomentum[Internal, 1], Sqrt[2]*FCGV["MZ"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], FCGV["MZ"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
        Sqrt[2]*FCGV["MZ"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
         FourMomentum[Outgoing, 2], FCGV["MZ"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
         FourMomentum[Outgoing, 2], Sqrt[2]*FCGV["MZ"]]]*
      FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
       Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1], Index[Lorentz, 4]]*
      FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1] + 
        FourMomentum[Outgoing, 2], Index[Lorentz, 1]]*
      FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1] + 
        FourMomentum[Outgoing, 2], Index[Lorentz, 2]] + 
     FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
        Sqrt[2]*FCGV["MZ"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MZ"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], Sqrt[2]*FCGV["MZ"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
      FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
       Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1], Index[Lorentz, 4]]*
      FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]] + 
     FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
        Sqrt[2]*FCGV["MZ"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MZ"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MZ"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
        Sqrt[2]*FCGV["MZ"]]]*FAFourVector[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
       Index[Lorentz, 1]]*FAFourVector[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
       Index[Lorentz, 2]]*FAMetricTensor[Index[Lorentz, 3], 
       Index[Lorentz, 4]] + FAFeynAmpDenominator[FAPropagatorDenominator[
        FourMomentum[Internal, 1], Sqrt[2]*FCGV["MZ"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], FCGV["MZ"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
         FourMomentum[Outgoing, 2], FCGV["MZ"]]]*FAMetricTensor[
       Index[Lorentz, 1], Index[Lorentz, 2]]*FAMetricTensor[
       Index[Lorentz, 3], Index[Lorentz, 4]])*FCGV["EL"]^2)/(2*cw^2*sw^2)], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 5, Particles == 2, 
   Number == 16], Integral[FourMomentum[Internal, 1]], 
  (gc74*vev*FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
    (gc60*FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 3]] + 
     gc60*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 3]])*
    FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 4]]*
    (FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
        Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], Sqrt[2]*FCGV["MW"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
        Sqrt[2]*FCGV["MW"]]]*FAFourVector[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1], Index[Lorentz, 3]]*
      FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
       Index[Lorentz, 4]]*FAFourVector[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
       Index[Lorentz, 1]]*FAFourVector[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
       Index[Lorentz, 2]] + FAFeynAmpDenominator[FAPropagatorDenominator[
        FourMomentum[Internal, 1], Sqrt[2]*FCGV["MW"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
        Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
         FourMomentum[Outgoing, 2], FCGV["MW"]]]*
      FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
       Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1], Index[Lorentz, 4]]*
      FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]] + 
     FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
        Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
        Sqrt[2]*FCGV["MW"]]]*FAFourVector[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
       Index[Lorentz, 1]]*FAFourVector[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
       Index[Lorentz, 2]]*FAMetricTensor[Index[Lorentz, 3], 
       Index[Lorentz, 4]] + FAFeynAmpDenominator[FAPropagatorDenominator[
        FourMomentum[Internal, 1], Sqrt[2]*FCGV["MW"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
         FourMomentum[Outgoing, 2], FCGV["MW"]]]*FAMetricTensor[
       Index[Lorentz, 1], Index[Lorentz, 2]]*FAMetricTensor[
       Index[Lorentz, 3], Index[Lorentz, 4]])*FCGV["EL"]^2)/(2*sw^2)], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 5, Particles == 3, 
   Number == 17], Integral[FourMomentum[Internal, 1]], 
  (gc62*vev*FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
    (gc72*FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 3]] + 
     gc72*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 3]])*
    FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 4]]*
    (FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
        Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], Sqrt[2]*FCGV["MW"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
        Sqrt[2]*FCGV["MW"]]]*FAFourVector[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1], Index[Lorentz, 3]]*
      FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
       Index[Lorentz, 4]]*FAFourVector[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
       Index[Lorentz, 1]]*FAFourVector[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
       Index[Lorentz, 2]] + FAFeynAmpDenominator[FAPropagatorDenominator[
        FourMomentum[Internal, 1], Sqrt[2]*FCGV["MW"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
        Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
         FourMomentum[Outgoing, 2], FCGV["MW"]]]*
      FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
       Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1], Index[Lorentz, 4]]*
      FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]] + 
     FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
        Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
        Sqrt[2]*FCGV["MW"]]]*FAFourVector[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
       Index[Lorentz, 1]]*FAFourVector[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
       Index[Lorentz, 2]]*FAMetricTensor[Index[Lorentz, 3], 
       Index[Lorentz, 4]] + FAFeynAmpDenominator[FAPropagatorDenominator[
        FourMomentum[Internal, 1], Sqrt[2]*FCGV["MW"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
         FourMomentum[Outgoing, 2], FCGV["MW"]]]*FAMetricTensor[
       Index[Lorentz, 1], Index[Lorentz, 2]]*FAMetricTensor[
       Index[Lorentz, 3], Index[Lorentz, 4]])*FCGV["EL"]^2)/(2*sw^2)], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 6, Particles == 1, 
   Number == 18], Integral[FourMomentum[Internal, 1]], 
  (gc92*(cw^2 + sw^2)^2*vev*FAFourVector[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
     Index[Lorentz, 1]]*(gc90*FAFourVector[FourMomentum[Internal, 1] - 
        FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
       Index[Lorentz, 4]] + gc90*FAFourVector[-FourMomentum[Outgoing, 2], 
       Index[Lorentz, 4]])*FAMetricTensor[Index[Lorentz, 2], 
     Index[Lorentz, 3]]*(FAFeynAmpDenominator[FAPropagatorDenominator[
        FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1], Sqrt[2]*FCGV["MZ"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], FCGV["MZ"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
        Sqrt[2]*FCGV["MZ"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
         FourMomentum[Outgoing, 2], Sqrt[2]*FCGV["MZ"]]]*
      FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
      FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
      FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
       Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1], Index[Lorentz, 4]] + 
     FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
        FCGV["MZ"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], FCGV["MZ"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
        Sqrt[2]*FCGV["MZ"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
         FourMomentum[Outgoing, 2], Sqrt[2]*FCGV["MZ"]]]*
      FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
       Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1], Index[Lorentz, 4]]*
      FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]] + 
     FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
        FCGV["MZ"]], FAPropagatorDenominator[FourMomentum[Internal, 1], 
        Sqrt[2]*FCGV["MZ"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MZ"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
        Sqrt[2]*FCGV["MZ"]]]*FAFourVector[FourMomentum[Internal, 1], 
       Index[Lorentz, 1]]*FAFourVector[FourMomentum[Internal, 1], 
       Index[Lorentz, 2]]*FAMetricTensor[Index[Lorentz, 3], 
       Index[Lorentz, 4]] + FAFeynAmpDenominator[FAPropagatorDenominator[
        FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MZ"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
        Sqrt[2]*FCGV["MZ"]]]*FAMetricTensor[Index[Lorentz, 1], 
       Index[Lorentz, 2]]*FAMetricTensor[Index[Lorentz, 3], 
       Index[Lorentz, 4]])*FCGV["EL"]^2)/(2*cw^2*sw^2)], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 6, Particles == 2, 
   Number == 19], Integral[FourMomentum[Internal, 1]], 
  (gc62*vev*FAFourVector[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
     Index[Lorentz, 1]]*(gc72*FAFourVector[FourMomentum[Internal, 1] - 
        FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
       Index[Lorentz, 4]] + gc72*FAFourVector[-FourMomentum[Outgoing, 2], 
       Index[Lorentz, 4]])*FAMetricTensor[Index[Lorentz, 2], 
     Index[Lorentz, 3]]*(FAFeynAmpDenominator[FAPropagatorDenominator[
        FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1], Sqrt[2]*FCGV["MW"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
        Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
         FourMomentum[Outgoing, 2], Sqrt[2]*FCGV["MW"]]]*
      FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
      FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
      FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
       Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1], Index[Lorentz, 4]] + 
     FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
        FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
        Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
         FourMomentum[Outgoing, 2], Sqrt[2]*FCGV["MW"]]]*
      FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
       Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1], Index[Lorentz, 4]]*
      FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]] + 
     FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
        FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1], 
        Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
        Sqrt[2]*FCGV["MW"]]]*FAFourVector[FourMomentum[Internal, 1], 
       Index[Lorentz, 1]]*FAFourVector[FourMomentum[Internal, 1], 
       Index[Lorentz, 2]]*FAMetricTensor[Index[Lorentz, 3], 
       Index[Lorentz, 4]] + FAFeynAmpDenominator[FAPropagatorDenominator[
        FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
        Sqrt[2]*FCGV["MW"]]]*FAMetricTensor[Index[Lorentz, 1], 
       Index[Lorentz, 2]]*FAMetricTensor[Index[Lorentz, 3], 
       Index[Lorentz, 4]])*FCGV["EL"]^2)/(2*sw^2)], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 6, Particles == 3, 
   Number == 20], Integral[FourMomentum[Internal, 1]], 
  (gc74*vev*FAFourVector[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
     Index[Lorentz, 1]]*(gc60*FAFourVector[FourMomentum[Internal, 1] - 
        FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
       Index[Lorentz, 4]] + gc60*FAFourVector[-FourMomentum[Outgoing, 2], 
       Index[Lorentz, 4]])*FAMetricTensor[Index[Lorentz, 2], 
     Index[Lorentz, 3]]*(FAFeynAmpDenominator[FAPropagatorDenominator[
        FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1], Sqrt[2]*FCGV["MW"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
        Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
         FourMomentum[Outgoing, 2], Sqrt[2]*FCGV["MW"]]]*
      FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
      FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
      FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
       Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1], Index[Lorentz, 4]] + 
     FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
        FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
        Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
         FourMomentum[Outgoing, 2], Sqrt[2]*FCGV["MW"]]]*
      FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
       Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1], Index[Lorentz, 4]]*
      FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]] + 
     FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
        FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1], 
        Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
        Sqrt[2]*FCGV["MW"]]]*FAFourVector[FourMomentum[Internal, 1], 
       Index[Lorentz, 1]]*FAFourVector[FourMomentum[Internal, 1], 
       Index[Lorentz, 2]]*FAMetricTensor[Index[Lorentz, 3], 
       Index[Lorentz, 4]] + FAFeynAmpDenominator[FAPropagatorDenominator[
        FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
        Sqrt[2]*FCGV["MW"]]]*FAMetricTensor[Index[Lorentz, 1], 
       Index[Lorentz, 2]]*FAMetricTensor[Index[Lorentz, 3], 
       Index[Lorentz, 4]])*FCGV["EL"]^2)/(2*sw^2)], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 7, Particles == 1, 
   Number == 21], Integral[FourMomentum[Internal, 1]], 
  -1/4*(gchi*(cw^2 + sw^2)^2*vev^2*
     (gc90*FAFourVector[FourMomentum[Internal, 1] - FourMomentum[Outgoing, 
          1], Index[Lorentz, 2]] + gc90*FAFourVector[
        -FourMomentum[Outgoing, 1], Index[Lorentz, 2]])*
     (gc90*FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 
          1], Index[Lorentz, 4]] + gc90*FAFourVector[
        -FourMomentum[Outgoing, 2], Index[Lorentz, 4]])*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
     (FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MZ"]], FAPropagatorDenominator[FourMomentum[Internal, 1], 
         Sqrt[2]*FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
         Sqrt[2]*FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
          FourMomentum[Outgoing, 2], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
          FourMomentum[Outgoing, 2], Sqrt[2]*FCGV["MZ"]]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1] + 
         FourMomentum[Outgoing, 2], Index[Lorentz, 3]]*
       FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1] + 
         FourMomentum[Outgoing, 2], Index[Lorentz, 4]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MZ"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], Sqrt[2]*FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
         Sqrt[2]*FCGV["MZ"]]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 4]]*FAMetricTensor[Index[Lorentz, 1], 
        Index[Lorentz, 2]] + FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Sqrt[2]*FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], Sqrt[2]*FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MZ"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], Sqrt[2]*FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
       FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]])*FCGV["EL"]^2)/
    (cw^2*sw^2)], FAFeynAmp[GraphID[Topology == 1, Generic == 7, 
   Particles == 2, Number == 22], Integral[FourMomentum[Internal, 1]], 
  -1/4*(gchi*vev^2*(gc72*FAFourVector[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], Index[Lorentz, 2]] + 
      gc72*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 2]])*
     (gc60*FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 
          1], Index[Lorentz, 4]] + gc60*FAFourVector[
        -FourMomentum[Outgoing, 2], Index[Lorentz, 4]])*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
     (FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1], 
         Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
         Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
          FourMomentum[Outgoing, 2], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
          FourMomentum[Outgoing, 2], Sqrt[2]*FCGV["MW"]]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1] + 
         FourMomentum[Outgoing, 2], Index[Lorentz, 3]]*
       FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1] + 
         FourMomentum[Outgoing, 2], Index[Lorentz, 4]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], Sqrt[2]*FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
         Sqrt[2]*FCGV["MW"]]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 4]]*FAMetricTensor[Index[Lorentz, 1], 
        Index[Lorentz, 2]] + FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Sqrt[2]*FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], Sqrt[2]*FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], Sqrt[2]*FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]]]*
       FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]])*FCGV["EL"]^2)/
    sw^2], FAFeynAmp[GraphID[Topology == 1, Generic == 7, Particles == 3, 
   Number == 23], Integral[FourMomentum[Internal, 1]], 
  -1/4*(gchi*vev^2*(gc60*FAFourVector[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], Index[Lorentz, 2]] + 
      gc60*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 2]])*
     (gc72*FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 
          1], Index[Lorentz, 4]] + gc72*FAFourVector[
        -FourMomentum[Outgoing, 2], Index[Lorentz, 4]])*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
     (FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1], 
         Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
         Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
          FourMomentum[Outgoing, 2], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
          FourMomentum[Outgoing, 2], Sqrt[2]*FCGV["MW"]]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1] + 
         FourMomentum[Outgoing, 2], Index[Lorentz, 3]]*
       FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1] + 
         FourMomentum[Outgoing, 2], Index[Lorentz, 4]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], Sqrt[2]*FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
         Sqrt[2]*FCGV["MW"]]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 4]]*FAMetricTensor[Index[Lorentz, 1], 
        Index[Lorentz, 2]] + FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Sqrt[2]*FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], Sqrt[2]*FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], Sqrt[2]*FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]]]*
       FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]])*FCGV["EL"]^2)/
    sw^2], FAFeynAmp[GraphID[Topology == 1, Generic == 8, Particles == 1, 
   Number == 24], Integral[FourMomentum[Internal, 1]], 
  -1/16*(gchi*(cw^2 + sw^2)^6*vev^4*FAMetricTensor[Index[Lorentz, 1], 
      Index[Lorentz, 3]]*FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 5]]*
     FAMetricTensor[Index[Lorentz, 4], Index[Lorentz, 6]]*
     (FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MZ"]], FAPropagatorDenominator[FourMomentum[Internal, 1], 
         Sqrt[2]*FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], Sqrt[2]*FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
         Sqrt[2]*FCGV["MZ"]]]*FAFourVector[FourMomentum[Internal, 1], 
        Index[Lorentz, 1]]*FAFourVector[FourMomentum[Internal, 1], 
        Index[Lorentz, 2]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1], Index[Lorentz, 5]]*
       FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
        Index[Lorentz, 6]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 4]] + FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], Sqrt[2]*FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
         Sqrt[2]*FCGV["MZ"]]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1], Index[Lorentz, 5]]*
       FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
        Index[Lorentz, 6]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 4]]*FAMetricTensor[Index[Lorentz, 1], 
        Index[Lorentz, 2]] + FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Sqrt[2]*FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
         Sqrt[2]*FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
          FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
        Index[Lorentz, 5]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1], Index[Lorentz, 6]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MZ"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
         Sqrt[2]*FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
          FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
       FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
        Index[Lorentz, 5]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1], Index[Lorentz, 6]]*
       FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MZ"]], FAPropagatorDenominator[FourMomentum[Internal, 1], 
         Sqrt[2]*FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
         Sqrt[2]*FCGV["MZ"]]]*FAFourVector[FourMomentum[Internal, 1], 
        Index[Lorentz, 1]]*FAFourVector[FourMomentum[Internal, 1], 
        Index[Lorentz, 2]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 4]]*FAMetricTensor[Index[Lorentz, 5], 
        Index[Lorentz, 6]] + FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
         Sqrt[2]*FCGV["MZ"]]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 4]]*FAMetricTensor[Index[Lorentz, 1], 
        Index[Lorentz, 2]]*FAMetricTensor[Index[Lorentz, 5], 
        Index[Lorentz, 6]] + FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Sqrt[2]*FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
          FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]]*
       FAMetricTensor[Index[Lorentz, 5], Index[Lorentz, 6]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MZ"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
          FourMomentum[Outgoing, 2], FCGV["MZ"]]]*FAMetricTensor[
        Index[Lorentz, 1], Index[Lorentz, 2]]*FAMetricTensor[
        Index[Lorentz, 3], Index[Lorentz, 4]]*FAMetricTensor[
        Index[Lorentz, 5], Index[Lorentz, 6]])*FCGV["EL"]^6)/(cw^6*sw^6)], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 8, Particles == 2, 
   Number == 25], Integral[FourMomentum[Internal, 1]], 
  -1/16*(gchi*vev^4*FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
     FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 5]]*
     FAMetricTensor[Index[Lorentz, 4], Index[Lorentz, 6]]*
     (FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1], 
         Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], Sqrt[2]*FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
         Sqrt[2]*FCGV["MW"]]]*FAFourVector[FourMomentum[Internal, 1], 
        Index[Lorentz, 1]]*FAFourVector[FourMomentum[Internal, 1], 
        Index[Lorentz, 2]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1], Index[Lorentz, 5]]*
       FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
        Index[Lorentz, 6]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 4]] + FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], Sqrt[2]*FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
         Sqrt[2]*FCGV["MW"]]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1], Index[Lorentz, 5]]*
       FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
        Index[Lorentz, 6]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 4]]*FAMetricTensor[Index[Lorentz, 1], 
        Index[Lorentz, 2]] + FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Sqrt[2]*FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
         Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
          FourMomentum[Outgoing, 2], FCGV["MW"]]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
        Index[Lorentz, 5]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1], Index[Lorentz, 6]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
         Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
          FourMomentum[Outgoing, 2], FCGV["MW"]]]*
       FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
        Index[Lorentz, 5]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1], Index[Lorentz, 6]]*
       FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1], 
         Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
         Sqrt[2]*FCGV["MW"]]]*FAFourVector[FourMomentum[Internal, 1], 
        Index[Lorentz, 1]]*FAFourVector[FourMomentum[Internal, 1], 
        Index[Lorentz, 2]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 4]]*FAMetricTensor[Index[Lorentz, 5], 
        Index[Lorentz, 6]] + FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
         Sqrt[2]*FCGV["MW"]]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 4]]*FAMetricTensor[Index[Lorentz, 1], 
        Index[Lorentz, 2]]*FAMetricTensor[Index[Lorentz, 5], 
        Index[Lorentz, 6]] + FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Sqrt[2]*FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
          FourMomentum[Outgoing, 2], FCGV["MW"]]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]]*
       FAMetricTensor[Index[Lorentz, 5], Index[Lorentz, 6]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
          FourMomentum[Outgoing, 2], FCGV["MW"]]]*FAMetricTensor[
        Index[Lorentz, 1], Index[Lorentz, 2]]*FAMetricTensor[
        Index[Lorentz, 3], Index[Lorentz, 4]]*FAMetricTensor[
        Index[Lorentz, 5], Index[Lorentz, 6]])*FCGV["EL"]^6)/sw^6], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 8, Particles == 3, 
   Number == 26], Integral[FourMomentum[Internal, 1]], 
  -1/16*(gchi*vev^4*FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
     FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 5]]*
     FAMetricTensor[Index[Lorentz, 4], Index[Lorentz, 6]]*
     (FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1], 
         Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], Sqrt[2]*FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
         Sqrt[2]*FCGV["MW"]]]*FAFourVector[FourMomentum[Internal, 1], 
        Index[Lorentz, 1]]*FAFourVector[FourMomentum[Internal, 1], 
        Index[Lorentz, 2]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1], Index[Lorentz, 5]]*
       FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
        Index[Lorentz, 6]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 4]] + FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], Sqrt[2]*FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
         Sqrt[2]*FCGV["MW"]]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1], Index[Lorentz, 5]]*
       FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
        Index[Lorentz, 6]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 4]]*FAMetricTensor[Index[Lorentz, 1], 
        Index[Lorentz, 2]] + FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Sqrt[2]*FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
         Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
          FourMomentum[Outgoing, 2], FCGV["MW"]]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
        Index[Lorentz, 5]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1], Index[Lorentz, 6]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
         Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
          FourMomentum[Outgoing, 2], FCGV["MW"]]]*
       FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
        Index[Lorentz, 5]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1], Index[Lorentz, 6]]*
       FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1], 
         Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
         Sqrt[2]*FCGV["MW"]]]*FAFourVector[FourMomentum[Internal, 1], 
        Index[Lorentz, 1]]*FAFourVector[FourMomentum[Internal, 1], 
        Index[Lorentz, 2]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 4]]*FAMetricTensor[Index[Lorentz, 5], 
        Index[Lorentz, 6]] + FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
         Sqrt[2]*FCGV["MW"]]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 4]]*FAMetricTensor[Index[Lorentz, 1], 
        Index[Lorentz, 2]]*FAMetricTensor[Index[Lorentz, 5], 
        Index[Lorentz, 6]] + FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Sqrt[2]*FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
          FourMomentum[Outgoing, 2], FCGV["MW"]]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]]*
       FAMetricTensor[Index[Lorentz, 5], Index[Lorentz, 6]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
          FourMomentum[Outgoing, 2], FCGV["MW"]]]*FAMetricTensor[
        Index[Lorentz, 1], Index[Lorentz, 2]]*FAMetricTensor[
        Index[Lorentz, 3], Index[Lorentz, 4]]*FAMetricTensor[
        Index[Lorentz, 5], Index[Lorentz, 6]])*FCGV["EL"]^6)/sw^6], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 1, 
   Number == 27], Integral[FourMomentum[Internal, 1]], 
  -3*gc16*lam*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], Sqrt[2]*FCGV["MH"]], 
    FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
     Sqrt[2]*FCGV["MH"]]]*FAScalarProduct[-FourMomentum[Internal, 1], 
    FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
     FourMomentum[Outgoing, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 2, 
   Number == 28], Integral[FourMomentum[Internal, 1]], 
  -(gc12*lam*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], Sqrt[2]*FCGV["MZ"]], 
     FAPropagatorDenominator[FourMomentum[Internal, 1] - 
       FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
      Sqrt[2]*FCGV["MZ"]]]*FAScalarProduct[-FourMomentum[Internal, 1], 
     FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
      FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 3, 
   Number == 29], Integral[FourMomentum[Internal, 1]], 
  -2*gc15*lam*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], Sqrt[2]*FCGV["MW"]], 
    FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
     Sqrt[2]*FCGV["MW"]]]*FAScalarProduct[-FourMomentum[Internal, 1], 
    FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
     FourMomentum[Outgoing, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 1, 
   Number == 30], Integral[FourMomentum[Internal, 1]], 
  -1/16*(gchi*(cw^2 + sw^2)^4*vev^2*FAMetricTensor[Index[Lorentz, 1], 
      Index[Lorentz, 3]]*FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 4]]*
     (FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MZ"]], FAPropagatorDenominator[FourMomentum[Internal, 1], 
         Sqrt[2]*FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
          FourMomentum[Outgoing, 2], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
          FourMomentum[Outgoing, 2], Sqrt[2]*FCGV["MZ"]]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1] + 
         FourMomentum[Outgoing, 2], Index[Lorentz, 3]]*
       FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1] + 
         FourMomentum[Outgoing, 2], Index[Lorentz, 4]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MZ"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
         Sqrt[2]*FCGV["MZ"]]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 4]]*FAMetricTensor[Index[Lorentz, 1], 
        Index[Lorentz, 2]] + FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Sqrt[2]*FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MZ"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
       FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]])*FCGV["EL"]^4)/
    (cw^4*sw^4)], FAFeynAmp[GraphID[Topology == 1, Generic == 2, 
   Particles == 2, Number == 31], Integral[FourMomentum[Internal, 1]], 
  -1/8*(gchi*vev^2*FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
     FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 4]]*
     (FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1], 
         Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
          FourMomentum[Outgoing, 2], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
          FourMomentum[Outgoing, 2], Sqrt[2]*FCGV["MW"]]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1] + 
         FourMomentum[Outgoing, 2], Index[Lorentz, 3]]*
       FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1] + 
         FourMomentum[Outgoing, 2], Index[Lorentz, 4]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
         Sqrt[2]*FCGV["MW"]]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 4]]*FAMetricTensor[Index[Lorentz, 1], 
        Index[Lorentz, 2]] + FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Sqrt[2]*FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]]]*
       FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]])*FCGV["EL"]^4)/
    sw^4], FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 1, 
   Number == 32], Integral[FourMomentum[Internal, 1]], 
  (gc90*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]] + 
    gc90*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 1]])*
   (gc91*FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 2]] + 
    gc91*FAFourVector[-FourMomentum[Outgoing, 2], Index[Lorentz, 2]])*
   (FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
       Sqrt[2]*FCGV["MZ"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], FCGV["MZ"]], 
      FAPropagatorDenominator[FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1], Sqrt[2]*FCGV["MZ"]]]*
     FAFourVector[FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
      Index[Lorentz, 1]]*FAFourVector[FourMomentum[Internal, 1] + 
       FourMomentum[Outgoing, 1], Index[Lorentz, 2]] + 
    FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
       Sqrt[2]*FCGV["MZ"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], FCGV["MZ"]]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 2, 
   Number == 33], Integral[FourMomentum[Internal, 1]], 
  (gc72*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]] + 
    gc72*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 1]])*
   (gc61*FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 2]] + 
    gc61*FAFourVector[-FourMomentum[Outgoing, 2], Index[Lorentz, 2]])*
   (FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
       Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], FCGV["MW"]], 
      FAPropagatorDenominator[FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1], Sqrt[2]*FCGV["MW"]]]*
     FAFourVector[FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
      Index[Lorentz, 1]]*FAFourVector[FourMomentum[Internal, 1] + 
       FourMomentum[Outgoing, 1], Index[Lorentz, 2]] + 
    FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
       Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], FCGV["MW"]]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 3, 
   Number == 34], Integral[FourMomentum[Internal, 1]], 
  (gc60*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]] + 
    gc60*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 1]])*
   (gc73*FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 2]] + 
    gc73*FAFourVector[-FourMomentum[Outgoing, 2], Index[Lorentz, 2]])*
   (FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
       Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], FCGV["MW"]], 
      FAPropagatorDenominator[FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1], Sqrt[2]*FCGV["MW"]]]*
     FAFourVector[FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
      Index[Lorentz, 1]]*FAFourVector[FourMomentum[Internal, 1] + 
       FourMomentum[Outgoing, 1], Index[Lorentz, 2]] + 
    FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
       Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], FCGV["MW"]]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 1, 
   Number == 35], Integral[FourMomentum[Internal, 1]], 
  -1/8*(gchi*(cw^2 + sw^2)^4*vev^2*FAMetricTensor[Index[Lorentz, 1], 
      Index[Lorentz, 3]]*FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 4]]*
     (FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MZ"]], FAPropagatorDenominator[FourMomentum[Internal, 1], 
         Sqrt[2]*FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 1], Sqrt[2]*FCGV["MZ"]]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAFourVector[FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
        Index[Lorentz, 3]]*FAFourVector[FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1], Index[Lorentz, 4]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MZ"]], FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 1], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
         Sqrt[2]*FCGV["MZ"]]]*FAFourVector[FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1], Index[Lorentz, 3]]*
       FAFourVector[FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
        Index[Lorentz, 4]]*FAMetricTensor[Index[Lorentz, 1], 
        Index[Lorentz, 2]] + FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Sqrt[2]*FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 1], FCGV["MZ"]]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MZ"]], FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 1], FCGV["MZ"]]]*FAMetricTensor[
        Index[Lorentz, 1], Index[Lorentz, 2]]*FAMetricTensor[
        Index[Lorentz, 3], Index[Lorentz, 4]])*FCGV["EL"]^4)/(cw^4*sw^4)], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 2, 
   Number == 36], Integral[FourMomentum[Internal, 1]], 
  -1/4*(gchi*vev^2*FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
     FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 4]]*
     (FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1], 
         Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 1], Sqrt[2]*FCGV["MW"]]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAFourVector[FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
        Index[Lorentz, 3]]*FAFourVector[FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1], Index[Lorentz, 4]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
         Sqrt[2]*FCGV["MW"]]]*FAFourVector[FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1], Index[Lorentz, 3]]*
       FAFourVector[FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
        Index[Lorentz, 4]]*FAMetricTensor[Index[Lorentz, 1], 
        Index[Lorentz, 2]] + FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Sqrt[2]*FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 1], FCGV["MW"]]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 1], FCGV["MW"]]]*FAMetricTensor[
        Index[Lorentz, 1], Index[Lorentz, 2]]*FAMetricTensor[
        Index[Lorentz, 3], Index[Lorentz, 4]])*FCGV["EL"]^4)/sw^4], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 1, 
   Number == 37], Integral[FourMomentum[Internal, 1]], 
  (gc91*FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 2]] + 
    gc91*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 2]])*
   (gc90*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]] + 
    gc90*FAFourVector[-FourMomentum[Outgoing, 2], Index[Lorentz, 1]])*
   (FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
       Sqrt[2]*FCGV["MZ"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], FCGV["MZ"]], 
      FAPropagatorDenominator[FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 2], Sqrt[2]*FCGV["MZ"]]]*
     FAFourVector[FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], 
      Index[Lorentz, 1]]*FAFourVector[FourMomentum[Internal, 1] + 
       FourMomentum[Outgoing, 2], Index[Lorentz, 2]] + 
    FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
       Sqrt[2]*FCGV["MZ"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 2, 
   Number == 38], Integral[FourMomentum[Internal, 1]], 
  (gc61*FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 2]] + 
    gc61*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 2]])*
   (gc72*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]] + 
    gc72*FAFourVector[-FourMomentum[Outgoing, 2], Index[Lorentz, 1]])*
   (FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
       Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], FCGV["MW"]], 
      FAPropagatorDenominator[FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 2], Sqrt[2]*FCGV["MW"]]]*
     FAFourVector[FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], 
      Index[Lorentz, 1]]*FAFourVector[FourMomentum[Internal, 1] + 
       FourMomentum[Outgoing, 2], Index[Lorentz, 2]] + 
    FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
       Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], FCGV["MW"]]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 3, 
   Number == 39], Integral[FourMomentum[Internal, 1]], 
  (gc73*FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 2]] + 
    gc73*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 2]])*
   (gc60*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]] + 
    gc60*FAFourVector[-FourMomentum[Outgoing, 2], Index[Lorentz, 1]])*
   (FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
       Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], FCGV["MW"]], 
      FAPropagatorDenominator[FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 2], Sqrt[2]*FCGV["MW"]]]*
     FAFourVector[FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], 
      Index[Lorentz, 1]]*FAFourVector[FourMomentum[Internal, 1] + 
       FourMomentum[Outgoing, 2], Index[Lorentz, 2]] + 
    FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
       Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], FCGV["MW"]]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 1, 
   Number == 40], Integral[FourMomentum[Internal, 1]], 
  -1/8*(gchi*(cw^2 + sw^2)^4*vev^2*FAMetricTensor[Index[Lorentz, 1], 
      Index[Lorentz, 3]]*FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 4]]*
     (FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MZ"]], FAPropagatorDenominator[FourMomentum[Internal, 1], 
         Sqrt[2]*FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 2], Sqrt[2]*FCGV["MZ"]]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAFourVector[FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 3]]*FAFourVector[FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 2], Index[Lorentz, 4]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MZ"]], FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 2], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], 
         Sqrt[2]*FCGV["MZ"]]]*FAFourVector[FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 2], Index[Lorentz, 3]]*
       FAFourVector[FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 4]]*FAMetricTensor[Index[Lorentz, 1], 
        Index[Lorentz, 2]] + FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Sqrt[2]*FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MZ"]], FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 2], FCGV["MZ"]]]*FAMetricTensor[
        Index[Lorentz, 1], Index[Lorentz, 2]]*FAMetricTensor[
        Index[Lorentz, 3], Index[Lorentz, 4]])*FCGV["EL"]^4)/(cw^4*sw^4)], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 2, 
   Number == 41], Integral[FourMomentum[Internal, 1]], 
  -1/4*(gchi*vev^2*FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
     FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 4]]*
     (FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1], 
         Sqrt[2]*FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 2], Sqrt[2]*FCGV["MW"]]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAFourVector[FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 3]]*FAFourVector[FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 2], Index[Lorentz, 4]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 2], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], 
         Sqrt[2]*FCGV["MW"]]]*FAFourVector[FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 2], Index[Lorentz, 3]]*
       FAFourVector[FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 4]]*FAMetricTensor[Index[Lorentz, 1], 
        Index[Lorentz, 2]] + FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Sqrt[2]*FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 2], FCGV["MW"]]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 2], FCGV["MW"]]]*FAMetricTensor[
        Index[Lorentz, 1], Index[Lorentz, 2]]*FAMetricTensor[
        Index[Lorentz, 3], Index[Lorentz, 4]])*FCGV["EL"]^4)/sw^4]]
