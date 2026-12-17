FAFeynAmpList[Process -> {{S[100], FourMomentum[Incoming, 1], Mchi, {}}} -> 
    {{S[3], FourMomentum[Outgoing, 1], FCGV["MW"], {Q}}, 
     {-S[3], FourMomentum[Outgoing, 2], FCGV["MW"], {-Q}}}, 
  Model -> {"SMchi_FA"}, GenericModel -> {"SMchi_FA"}, 
  AmplitudeLevel -> {Particles}, ExcludeParticles -> {}, 
  ExcludeFieldPoints -> {}, LastSelections -> {}][
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 1, Number == 1], 
  Integral[FourMomentum[Internal, 1]], 
  -(gc16*gc8^2*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MH"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
     FAPropagatorDenominator[FourMomentum[Internal, 1] - 
       FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MH"]]]*
    FAScalarProduct[-FourMomentum[Internal, 1], FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 2, Number == 2], 
  Integral[FourMomentum[Internal, 1]], 
  -(gc15*gc8^2*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MH"]], 
     FAPropagatorDenominator[FourMomentum[Internal, 1] - 
       FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]]]*
    FAScalarProduct[-FourMomentum[Internal, 1], FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 3, Number == 3], 
  Integral[FourMomentum[Internal, 1]], 
  -(gc15^3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], Mchi], 
     FAPropagatorDenominator[FourMomentum[Internal, 1] - 
       FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]]]*
    FAScalarProduct[-FourMomentum[Internal, 1], FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]]*
    FAScalarProduct[FourMomentum[Internal, 1], -FourMomentum[Outgoing, 1]]*
    FAScalarProduct[-FourMomentum[Outgoing, 2], -FourMomentum[Internal, 1] + 
      FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 1, Number == 4], 
  Integral[FourMomentum[Internal, 1]], 
  -(gc15*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 0], 
     FAPropagatorDenominator[FourMomentum[Internal, 1] - 
       FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]]]*
    ((-I)*gc13*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]] + 
     I*gc13*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 1]])*
    ((-I)*gc13*FAFourVector[-FourMomentum[Outgoing, 2], Index[Lorentz, 2]] + 
     I*gc13*FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 
         1] + FourMomentum[Outgoing, 2], Index[Lorentz, 2]])*
    FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
    FAScalarProduct[-FourMomentum[Internal, 1], FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 2, Number == 5], 
  Integral[FourMomentum[Internal, 1]], 
  -(gc15*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MZ"]], 
     FAPropagatorDenominator[FourMomentum[Internal, 1] - 
       FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]]]*
    ((-I)*gc93*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]] + 
     I*gc93*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 1]])*
    ((-I)*gc93*FAFourVector[-FourMomentum[Outgoing, 2], Index[Lorentz, 2]] + 
     I*gc93*FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 
         1] + FourMomentum[Outgoing, 2], Index[Lorentz, 2]])*
    FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
    FAScalarProduct[-FourMomentum[Internal, 1], FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 3, Number == 6], 
  Integral[FourMomentum[Internal, 1]], 
  -(gc16*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MH"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
     FAPropagatorDenominator[FourMomentum[Internal, 1] - 
       FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MH"]]]*
    (gc60*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]] + 
     gc60*FAFourVector[FourMomentum[Outgoing, 1], Index[Lorentz, 1]])*
    (gc72*FAFourVector[FourMomentum[Outgoing, 2], Index[Lorentz, 2]] + 
     gc72*FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 
         1] + FourMomentum[Outgoing, 2], Index[Lorentz, 2]])*
    FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
    FAScalarProduct[-FourMomentum[Internal, 1], FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 4, Number == 7], 
  Integral[FourMomentum[Internal, 1]], 
  -(gc12*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
     FAPropagatorDenominator[FourMomentum[Internal, 1] - 
       FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
    ((-I)*gc58*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]] + 
     I*gc58*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 1]])*
    (I*gc70*FAFourVector[-FourMomentum[Outgoing, 2], Index[Lorentz, 2]] - 
     I*gc70*FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 
         1] + FourMomentum[Outgoing, 2], Index[Lorentz, 2]])*
    FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
    FAScalarProduct[-FourMomentum[Internal, 1], FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 3, Particles == 1, Number == 8], 
  Integral[FourMomentum[Internal, 1]], 
  gc62*gc8*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
     FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MH"]], 
    FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]]]*
   FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
   (gc72*FAFourVector[FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
      Index[Lorentz, 2]] + gc72*FAFourVector[FourMomentum[Outgoing, 2], 
      Index[Lorentz, 2]])*FAMetricTensor[Index[Lorentz, 1], 
    Index[Lorentz, 2]]], FAFeynAmp[GraphID[Topology == 1, Generic == 3, 
   Particles == 2, Number == 9], Integral[FourMomentum[Internal, 1]], 
  gc15*gc62*gc74*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
     FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], Mchi], 
    FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]]]*
   FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
   FAFourVector[-FourMomentum[Outgoing, 2], Index[Lorentz, 2]]*
   FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
   FAScalarProduct[FourMomentum[Internal, 1], -FourMomentum[Outgoing, 1]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 4, Particles == 1, 
   Number == 10], Integral[FourMomentum[Internal, 1]], 
  gc74*gc8*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
     FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MH"]], 
    FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]]]*
   (gc60*FAFourVector[FourMomentum[Outgoing, 1], Index[Lorentz, 2]] + 
    gc60*FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
      Index[Lorentz, 2]])*FAFourVector[-FourMomentum[Internal, 1] + 
     FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
    Index[Lorentz, 1]]*FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 4, Particles == 2, 
   Number == 11], Integral[FourMomentum[Internal, 1]], 
  gc15*gc62*gc74*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
     FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], Mchi], 
    FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]]]*
   FAFourVector[FourMomentum[Outgoing, 1], Index[Lorentz, 2]]*
   FAFourVector[FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
     FourMomentum[Outgoing, 2], Index[Lorentz, 1]]*
   FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
   FAScalarProduct[-FourMomentum[Outgoing, 2], -FourMomentum[Internal, 1] + 
     FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 5, Particles == 1, 
   Number == 12], Integral[FourMomentum[Internal, 1]], 
  ((-1/2*I)*gc62*vev*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 0], 
     FAPropagatorDenominator[FourMomentum[Internal, 1] - 
       FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]]]*
    FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
    ((-I)*gc13*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 3]] + 
     I*gc13*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 3]])*
    FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
    FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 4]]*
    FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]]*FCGV["EL"]^2)/sw], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 5, Particles == 2, 
   Number == 13], Integral[FourMomentum[Internal, 1]], 
  ((I/2)*gc92*vev*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
     FAPropagatorDenominator[FourMomentum[Internal, 1] - 
       FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
    FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
    ((-I)*gc58*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 3]] + 
     I*gc58*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 3]])*
    FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
    FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 4]]*
    FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]]*FCGV["EL"]^2)/cw], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 5, Particles == 3, 
   Number == 14], Integral[FourMomentum[Internal, 1]], 
  ((I/2)*gc62*vev*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MZ"]], 
     FAPropagatorDenominator[FourMomentum[Internal, 1] - 
       FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]]]*
    FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
    ((-I)*gc93*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 3]] + 
     I*gc93*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 3]])*
    FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
    FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 4]]*
    FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]]*FCGV["EL"]^2)/cw], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 6, Particles == 1, 
   Number == 15], Integral[FourMomentum[Internal, 1]], 
  ((I/2)*gc74*vev*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 0], 
     FAPropagatorDenominator[FourMomentum[Internal, 1] - 
       FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]]]*
    FAFourVector[FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
      FourMomentum[Outgoing, 2], Index[Lorentz, 1]]*
    ((-I)*gc13*FAFourVector[-FourMomentum[Outgoing, 2], Index[Lorentz, 4]] + 
     I*gc13*FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 
         1] + FourMomentum[Outgoing, 2], Index[Lorentz, 4]])*
    FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
    FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 3]]*
    FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]]*FCGV["EL"]^2)/sw], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 6, Particles == 2, 
   Number == 16], Integral[FourMomentum[Internal, 1]], 
  ((-1/2*I)*gc92*vev*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
     FAPropagatorDenominator[FourMomentum[Internal, 1] - 
       FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
    FAFourVector[FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
      FourMomentum[Outgoing, 2], Index[Lorentz, 1]]*
    (I*gc70*FAFourVector[-FourMomentum[Outgoing, 2], Index[Lorentz, 4]] - 
     I*gc70*FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 
         1] + FourMomentum[Outgoing, 2], Index[Lorentz, 4]])*
    FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
    FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 3]]*
    FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]]*FCGV["EL"]^2)/cw], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 6, Particles == 3, 
   Number == 17], Integral[FourMomentum[Internal, 1]], 
  ((-1/2*I)*gc74*vev*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MZ"]], 
     FAPropagatorDenominator[FourMomentum[Internal, 1] - 
       FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]]]*
    FAFourVector[FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
      FourMomentum[Outgoing, 2], Index[Lorentz, 1]]*
    ((-I)*gc93*FAFourVector[-FourMomentum[Outgoing, 2], Index[Lorentz, 4]] + 
     I*gc93*FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 
         1] + FourMomentum[Outgoing, 2], Index[Lorentz, 4]])*
    FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
    FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 3]]*
    FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]]*FCGV["EL"]^2)/cw], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 7, Particles == 1, 
   Number == 18], Integral[FourMomentum[Internal, 1]], 
  -1/4*(gchi*(cw^2 + sw^2)^2*vev^2*FAFeynAmpDenominator[
      FAPropagatorDenominator[FourMomentum[Internal, 1], FCGV["MZ"]], 
      FAPropagatorDenominator[FourMomentum[Internal, 1] - 
        FourMomentum[Outgoing, 1], FCGV["MW"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
        FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
     (I*gc93*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 2]] - 
      I*gc93*FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 
          1], Index[Lorentz, 2]])*
     (I*gc93*FAFourVector[FourMomentum[Internal, 1] - FourMomentum[Outgoing, 
          1], Index[Lorentz, 4]] - I*gc93*FAFourVector[
        -FourMomentum[Outgoing, 2], Index[Lorentz, 4]])*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
     FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]]*FCGV["EL"]^2)/
    (cw^2*sw^2)], FAFeynAmp[GraphID[Topology == 1, Generic == 7, 
   Particles == 2, Number == 19], Integral[FourMomentum[Internal, 1]], 
  -1/4*(gchi*vev^2*FAFeynAmpDenominator[FAPropagatorDenominator[
       FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MH"]], 
      FAPropagatorDenominator[FourMomentum[Internal, 1] - 
        FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]]]*
     (gc60*FAFourVector[FourMomentum[Outgoing, 1], Index[Lorentz, 2]] + 
      gc60*FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 
          1], Index[Lorentz, 2]])*
     (gc72*FAFourVector[FourMomentum[Internal, 1] - FourMomentum[Outgoing, 
          1], Index[Lorentz, 4]] + gc72*FAFourVector[FourMomentum[Outgoing, 
         2], Index[Lorentz, 4]])*FAMetricTensor[Index[Lorentz, 1], 
      Index[Lorentz, 2]]*FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
     FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]]*FCGV["EL"]^2)/
    sw^2], FAFeynAmp[GraphID[Topology == 1, Generic == 7, Particles == 3, 
   Number == 20], Integral[FourMomentum[Internal, 1]], 
  -1/4*(gchi*vev^2*FAFeynAmpDenominator[FAPropagatorDenominator[
       FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MZ"]], 
      FAPropagatorDenominator[FourMomentum[Internal, 1] - 
        FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]]]*
     (I*gc58*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 2]] - 
      I*gc58*FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 
          1], Index[Lorentz, 2]])*
     ((-I)*gc70*FAFourVector[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], Index[Lorentz, 4]] + 
      I*gc70*FAFourVector[-FourMomentum[Outgoing, 2], Index[Lorentz, 4]])*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
     FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]]*FCGV["EL"]^2)/
    sw^2], FAFeynAmp[GraphID[Topology == 1, Generic == 7, Particles == 4, 
   Number == 21], Integral[FourMomentum[Internal, 1]], 
  -1/4*(gc62*gc74*gchi*vev^2*FAFeynAmpDenominator[FAPropagatorDenominator[
       FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], Mchi], 
      FAPropagatorDenominator[FourMomentum[Internal, 1] - 
        FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]]]*
     FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 2]]*
     FAFourVector[-FourMomentum[Outgoing, 2], Index[Lorentz, 4]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
     FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]]*FCGV["EL"]^2)/
    sw^2], FAFeynAmp[GraphID[Topology == 1, Generic == 8, Particles == 1, 
   Number == 22], Integral[FourMomentum[Internal, 1]], 
  -1/16*(gchi*(cw^2 + sw^2)^2*vev^4*FAFeynAmpDenominator[
      FAPropagatorDenominator[FourMomentum[Internal, 1], FCGV["MZ"]], 
      FAPropagatorDenominator[FourMomentum[Internal, 1] - 
        FourMomentum[Outgoing, 1], FCGV["MW"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
        FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
     FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 5]]*
     FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]]*
     FAMetricTensor[Index[Lorentz, 4], Index[Lorentz, 6]]*
     FAMetricTensor[Index[Lorentz, 5], Index[Lorentz, 6]]*FCGV["EL"]^6)/
    (cw^4*sw^2)], FAFeynAmp[GraphID[Topology == 1, Generic == 8, 
   Particles == 2, Number == 23], Integral[FourMomentum[Internal, 1]], 
  -1/16*(gchi*vev^4*FAFeynAmpDenominator[FAPropagatorDenominator[
       FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 0], 
      FAPropagatorDenominator[FourMomentum[Internal, 1] - 
        FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
     FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 5]]*
     FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]]*
     FAMetricTensor[Index[Lorentz, 4], Index[Lorentz, 6]]*
     FAMetricTensor[Index[Lorentz, 5], Index[Lorentz, 6]]*FCGV["EL"]^6)/
    sw^4], FAFeynAmp[GraphID[Topology == 1, Generic == 8, Particles == 3, 
   Number == 24], Integral[FourMomentum[Internal, 1]], 
  -1/16*(gchi*vev^4*FAFeynAmpDenominator[FAPropagatorDenominator[
       FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MZ"]], 
      FAPropagatorDenominator[FourMomentum[Internal, 1] - 
        FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
     FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 5]]*
     FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]]*
     FAMetricTensor[Index[Lorentz, 4], Index[Lorentz, 6]]*
     FAMetricTensor[Index[Lorentz, 5], Index[Lorentz, 6]]*FCGV["EL"]^6)/
    (cw^2*sw^2)], FAFeynAmp[GraphID[Topology == 1, Generic == 1, 
   Particles == 1, Number == 25], Integral[FourMomentum[Internal, 1]], 
  -(gc16*lam*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MH"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
       FourMomentum[Outgoing, 2], FCGV["MH"]]]*
    FAScalarProduct[-FourMomentum[Internal, 1], FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 2, 
   Number == 26], Integral[FourMomentum[Internal, 1]], 
  -(gc12*lam*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
       FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
    FAScalarProduct[-FourMomentum[Internal, 1], FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 3, 
   Number == 27], Integral[FourMomentum[Internal, 1]], 
  -4*gc15*lam*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
     FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
      FourMomentum[Outgoing, 2], FCGV["MW"]]]*
   FAScalarProduct[-FourMomentum[Internal, 1], FourMomentum[Internal, 1] - 
     FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 1, 
   Number == 28], Integral[FourMomentum[Internal, 1]], 
  -1/16*(gchi*(cw - sw)^2*(cw + sw)^2*(cw^2 + sw^2)^2*vev^2*
     FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
       FCGV["MZ"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
        FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
     FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 4]]*
     FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]]*FCGV["EL"]^4)/
    (cw^4*sw^4)], FAFeynAmp[GraphID[Topology == 1, Generic == 2, 
   Particles == 2, Number == 29], Integral[FourMomentum[Internal, 1]], 
  -1/8*(gchi*vev^2*FAFeynAmpDenominator[FAPropagatorDenominator[
       FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
        FourMomentum[Outgoing, 2], FCGV["MW"]]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
     FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 4]]*
     FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]]*FCGV["EL"]^4)/
    sw^4], FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 1, 
   Number == 30], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1] + 
      FourMomentum[Outgoing, 1], 0]]*
   ((-I)*gc13*FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]] + 
    I*gc13*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 1]])*
   (I*gc14*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]] - 
    I*gc14*FAFourVector[-FourMomentum[Outgoing, 2], Index[Lorentz, 2]])*
   FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 2, 
   Number == 31], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1] + 
      FourMomentum[Outgoing, 1], FCGV["MZ"]]]*
   ((-I)*gc93*FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]] + 
    I*gc93*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 1]])*
   (I*gc94*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]] - 
    I*gc94*FAFourVector[-FourMomentum[Outgoing, 2], Index[Lorentz, 2]])*
   FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 3, 
   Number == 32], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MH"]], FAPropagatorDenominator[FourMomentum[Internal, 1] + 
      FourMomentum[Outgoing, 1], FCGV["MW"]]]*
   (gc60*FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]] + 
    gc60*FAFourVector[FourMomentum[Outgoing, 1], Index[Lorentz, 1]])*
   (gc73*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]] + 
    gc73*FAFourVector[FourMomentum[Outgoing, 2], Index[Lorentz, 2]])*
   FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 4, 
   Number == 33], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MZ"]], FAPropagatorDenominator[FourMomentum[Internal, 1] + 
      FourMomentum[Outgoing, 1], FCGV["MW"]]]*
   ((-I)*gc58*FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]] + 
    I*gc58*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 1]])*
   ((-I)*gc71*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]] + 
    I*gc71*FAFourVector[-FourMomentum[Outgoing, 2], Index[Lorentz, 2]])*
   FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 1, 
   Number == 34], Integral[FourMomentum[Internal, 1]], 
  -1/4*(gchi*vev^2*FAFeynAmpDenominator[FAPropagatorDenominator[
       FourMomentum[Internal, 1], 0], FAPropagatorDenominator[
       FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], FCGV["MW"]]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
     FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 4]]*
     FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]]*FCGV["EL"]^4)/
    sw^2], FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 2, 
   Number == 35], Integral[FourMomentum[Internal, 1]], 
  -1/4*(gchi*vev^2*FAFeynAmpDenominator[FAPropagatorDenominator[
       FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], FCGV["MW"]]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
     FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 4]]*
     FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]]*FCGV["EL"]^4)/
    cw^2], FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 1, 
   Number == 36], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1] + 
      FourMomentum[Outgoing, 2], 0]]*
   ((-I)*gc14*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]] + 
    I*gc14*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 2]])*
   (I*gc13*FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]] - 
    I*gc13*FAFourVector[-FourMomentum[Outgoing, 2], Index[Lorentz, 1]])*
   FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 2, 
   Number == 37], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1] + 
      FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
   ((-I)*gc94*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]] + 
    I*gc94*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 2]])*
   (I*gc93*FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]] - 
    I*gc93*FAFourVector[-FourMomentum[Outgoing, 2], Index[Lorentz, 1]])*
   FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 3, 
   Number == 38], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MH"]], FAPropagatorDenominator[FourMomentum[Internal, 1] + 
      FourMomentum[Outgoing, 2], FCGV["MW"]]]*
   (gc61*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]] + 
    gc61*FAFourVector[FourMomentum[Outgoing, 1], Index[Lorentz, 2]])*
   (gc72*FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]] + 
    gc72*FAFourVector[FourMomentum[Outgoing, 2], Index[Lorentz, 1]])*
   FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 4, 
   Number == 39], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MZ"]], FAPropagatorDenominator[FourMomentum[Internal, 1] + 
      FourMomentum[Outgoing, 2], FCGV["MW"]]]*
   ((-I)*gc59*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]] + 
    I*gc59*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 2]])*
   ((-I)*gc70*FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]] + 
    I*gc70*FAFourVector[-FourMomentum[Outgoing, 2], Index[Lorentz, 1]])*
   FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 1, 
   Number == 40], Integral[FourMomentum[Internal, 1]], 
  -1/4*(gchi*vev^2*FAFeynAmpDenominator[FAPropagatorDenominator[
       FourMomentum[Internal, 1], 0], FAPropagatorDenominator[
       FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], FCGV["MW"]]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
     FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 4]]*
     FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]]*FCGV["EL"]^4)/
    sw^2], FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 2, 
   Number == 41], Integral[FourMomentum[Internal, 1]], 
  -1/4*(gchi*vev^2*FAFeynAmpDenominator[FAPropagatorDenominator[
       FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], FCGV["MW"]]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
     FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 4]]*
     FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]]*FCGV["EL"]^4)/
    cw^2], FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 1, 
   Number == 42], Integral[FourMomentum[Internal, 1]], 
  -(FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
      Me]]*(I*gc14*FAFourVector[-FourMomentum[Outgoing, 1], 
       Index[Lorentz, 2]] - I*gc14*FAFourVector[-FourMomentum[Outgoing, 2], 
       Index[Lorentz, 2]])*FAMetricTensor[Index[Lorentz, 1], 
     Index[Lorentz, 2]]*FAPropagatorDenominator[0, 0]*
    MatrixTrace[FANonCommutative[Me + FADiracSlash[
        -FourMomentum[Internal, 1]]], 
     (-I)*gc118*FANonCommutative[FADiracMatrix[Index[Lorentz, 1]], 
        FAChiralityProjector[-1]] - I*gc118*FANonCommutative[
        FADiracMatrix[Index[Lorentz, 1]], FAChiralityProjector[1]]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 2, 
   Number == 43], Integral[FourMomentum[Internal, 1]], 
  -(FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
      MMU]]*(I*gc14*FAFourVector[-FourMomentum[Outgoing, 1], 
       Index[Lorentz, 2]] - I*gc14*FAFourVector[-FourMomentum[Outgoing, 2], 
       Index[Lorentz, 2]])*FAMetricTensor[Index[Lorentz, 1], 
     Index[Lorentz, 2]]*FAPropagatorDenominator[0, 0]*
    MatrixTrace[FANonCommutative[MMU + FADiracSlash[
        -FourMomentum[Internal, 1]]], 
     (-I)*gc118*FANonCommutative[FADiracMatrix[Index[Lorentz, 1]], 
        FAChiralityProjector[-1]] - I*gc118*FANonCommutative[
        FADiracMatrix[Index[Lorentz, 1]], FAChiralityProjector[1]]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 3, 
   Number == 44], Integral[FourMomentum[Internal, 1]], 
  -(FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
      MTA]]*(I*gc14*FAFourVector[-FourMomentum[Outgoing, 1], 
       Index[Lorentz, 2]] - I*gc14*FAFourVector[-FourMomentum[Outgoing, 2], 
       Index[Lorentz, 2]])*FAMetricTensor[Index[Lorentz, 1], 
     Index[Lorentz, 2]]*FAPropagatorDenominator[0, 0]*
    MatrixTrace[FANonCommutative[MTA + FADiracSlash[
        -FourMomentum[Internal, 1]]], 
     (-I)*gc118*FANonCommutative[FADiracMatrix[Index[Lorentz, 1]], 
        FAChiralityProjector[-1]] - I*gc118*FANonCommutative[
        FADiracMatrix[Index[Lorentz, 1]], FAChiralityProjector[1]]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 4, 
   Number == 45], Integral[FourMomentum[Internal, 1]], 
  -(FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
      FCGV["MU"]]]*(I*gc14*FAFourVector[-FourMomentum[Outgoing, 1], 
       Index[Lorentz, 2]] - I*gc14*FAFourVector[-FourMomentum[Outgoing, 2], 
       Index[Lorentz, 2]])*FAMetricTensor[Index[Lorentz, 1], 
     Index[Lorentz, 2]]*FAPropagatorDenominator[0, 0]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MU"]], (-I)*gc119*FANonCommutative[FADiracMatrix[
         Index[Lorentz, 1]], FAChiralityProjector[-1]] - 
      I*gc119*FANonCommutative[FADiracMatrix[Index[Lorentz, 1]], 
        FAChiralityProjector[1]]]*SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 5, 
   Number == 46], Integral[FourMomentum[Internal, 1]], 
  -(FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
      FCGV["MC"]]]*(I*gc14*FAFourVector[-FourMomentum[Outgoing, 1], 
       Index[Lorentz, 2]] - I*gc14*FAFourVector[-FourMomentum[Outgoing, 2], 
       Index[Lorentz, 2]])*FAMetricTensor[Index[Lorentz, 1], 
     Index[Lorentz, 2]]*FAPropagatorDenominator[0, 0]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MC"]], (-I)*gc119*FANonCommutative[FADiracMatrix[
         Index[Lorentz, 1]], FAChiralityProjector[-1]] - 
      I*gc119*FANonCommutative[FADiracMatrix[Index[Lorentz, 1]], 
        FAChiralityProjector[1]]]*SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 6, 
   Number == 47], Integral[FourMomentum[Internal, 1]], 
  -(FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
      FCGV["MT"]]]*(I*gc14*FAFourVector[-FourMomentum[Outgoing, 1], 
       Index[Lorentz, 2]] - I*gc14*FAFourVector[-FourMomentum[Outgoing, 2], 
       Index[Lorentz, 2]])*FAMetricTensor[Index[Lorentz, 1], 
     Index[Lorentz, 2]]*FAPropagatorDenominator[0, 0]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MT"]], (-I)*gc119*FANonCommutative[FADiracMatrix[
         Index[Lorentz, 1]], FAChiralityProjector[-1]] - 
      I*gc119*FANonCommutative[FADiracMatrix[Index[Lorentz, 1]], 
        FAChiralityProjector[1]]]*SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 7, 
   Number == 48], Integral[FourMomentum[Internal, 1]], 
  -(FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
      FCGV["MD"]]]*(I*gc14*FAFourVector[-FourMomentum[Outgoing, 1], 
       Index[Lorentz, 2]] - I*gc14*FAFourVector[-FourMomentum[Outgoing, 2], 
       Index[Lorentz, 2]])*FAMetricTensor[Index[Lorentz, 1], 
     Index[Lorentz, 2]]*FAPropagatorDenominator[0, 0]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MD"]], (-I)*gc120*FANonCommutative[FADiracMatrix[
         Index[Lorentz, 1]], FAChiralityProjector[-1]] - 
      I*gc120*FANonCommutative[FADiracMatrix[Index[Lorentz, 1]], 
        FAChiralityProjector[1]]]*SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 8, 
   Number == 49], Integral[FourMomentum[Internal, 1]], 
  -(FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
      FCGV["MS"]]]*(I*gc14*FAFourVector[-FourMomentum[Outgoing, 1], 
       Index[Lorentz, 2]] - I*gc14*FAFourVector[-FourMomentum[Outgoing, 2], 
       Index[Lorentz, 2]])*FAMetricTensor[Index[Lorentz, 1], 
     Index[Lorentz, 2]]*FAPropagatorDenominator[0, 0]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MS"]], (-I)*gc120*FANonCommutative[FADiracMatrix[
         Index[Lorentz, 1]], FAChiralityProjector[-1]] - 
      I*gc120*FANonCommutative[FADiracMatrix[Index[Lorentz, 1]], 
        FAChiralityProjector[1]]]*SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 9, 
   Number == 50], Integral[FourMomentum[Internal, 1]], 
  -(FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
      FCGV["MB"]]]*(I*gc14*FAFourVector[-FourMomentum[Outgoing, 1], 
       Index[Lorentz, 2]] - I*gc14*FAFourVector[-FourMomentum[Outgoing, 2], 
       Index[Lorentz, 2]])*FAMetricTensor[Index[Lorentz, 1], 
     Index[Lorentz, 2]]*FAPropagatorDenominator[0, 0]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MB"]], (-I)*gc120*FANonCommutative[FADiracMatrix[
         Index[Lorentz, 1]], FAChiralityProjector[-1]] - 
      I*gc120*FANonCommutative[FADiracMatrix[Index[Lorentz, 1]], 
        FAChiralityProjector[1]]]*SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 10, 
   Number == 51], Integral[FourMomentum[Internal, 1]], 
  -(FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
      0]]*(I*gc94*FAFourVector[-FourMomentum[Outgoing, 1], 
       Index[Lorentz, 2]] - I*gc94*FAFourVector[-FourMomentum[Outgoing, 2], 
       Index[Lorentz, 2]])*FAMetricTensor[Index[Lorentz, 1], 
     Index[Lorentz, 2]]*FAPropagatorDenominator[0, FCGV["MZ"]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]]], 
     (-I)*gc129*FANonCommutative[FADiracMatrix[Index[Lorentz, 1]], 
       FAChiralityProjector[1]]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 11, 
   Number == 52], Integral[FourMomentum[Internal, 1]], 
  -(FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
      0]]*(I*gc94*FAFourVector[-FourMomentum[Outgoing, 1], 
       Index[Lorentz, 2]] - I*gc94*FAFourVector[-FourMomentum[Outgoing, 2], 
       Index[Lorentz, 2]])*FAMetricTensor[Index[Lorentz, 1], 
     Index[Lorentz, 2]]*FAPropagatorDenominator[0, FCGV["MZ"]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]]], 
     (-I)*gc129*FANonCommutative[FADiracMatrix[Index[Lorentz, 1]], 
       FAChiralityProjector[1]]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 12, 
   Number == 53], Integral[FourMomentum[Internal, 1]], 
  -(FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
      0]]*(I*gc94*FAFourVector[-FourMomentum[Outgoing, 1], 
       Index[Lorentz, 2]] - I*gc94*FAFourVector[-FourMomentum[Outgoing, 2], 
       Index[Lorentz, 2]])*FAMetricTensor[Index[Lorentz, 1], 
     Index[Lorentz, 2]]*FAPropagatorDenominator[0, FCGV["MZ"]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]]], 
     (-I)*gc129*FANonCommutative[FADiracMatrix[Index[Lorentz, 1]], 
       FAChiralityProjector[1]]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 13, 
   Number == 54], Integral[FourMomentum[Internal, 1]], 
  -(FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
      Me]]*(I*gc94*FAFourVector[-FourMomentum[Outgoing, 1], 
       Index[Lorentz, 2]] - I*gc94*FAFourVector[-FourMomentum[Outgoing, 2], 
       Index[Lorentz, 2]])*FAMetricTensor[Index[Lorentz, 1], 
     Index[Lorentz, 2]]*FAPropagatorDenominator[0, FCGV["MZ"]]*
    MatrixTrace[FANonCommutative[Me + FADiracSlash[
        -FourMomentum[Internal, 1]]], 
     (-I)*gc130R*FANonCommutative[FADiracMatrix[Index[Lorentz, 1]], 
        FAChiralityProjector[-1]] - I*gc130L*FANonCommutative[
        FADiracMatrix[Index[Lorentz, 1]], FAChiralityProjector[1]]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 14, 
   Number == 55], Integral[FourMomentum[Internal, 1]], 
  -(FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
      MMU]]*(I*gc94*FAFourVector[-FourMomentum[Outgoing, 1], 
       Index[Lorentz, 2]] - I*gc94*FAFourVector[-FourMomentum[Outgoing, 2], 
       Index[Lorentz, 2]])*FAMetricTensor[Index[Lorentz, 1], 
     Index[Lorentz, 2]]*FAPropagatorDenominator[0, FCGV["MZ"]]*
    MatrixTrace[FANonCommutative[MMU + FADiracSlash[
        -FourMomentum[Internal, 1]]], 
     (-I)*gc130R*FANonCommutative[FADiracMatrix[Index[Lorentz, 1]], 
        FAChiralityProjector[-1]] - I*gc130L*FANonCommutative[
        FADiracMatrix[Index[Lorentz, 1]], FAChiralityProjector[1]]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 15, 
   Number == 56], Integral[FourMomentum[Internal, 1]], 
  -(FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
      MTA]]*(I*gc94*FAFourVector[-FourMomentum[Outgoing, 1], 
       Index[Lorentz, 2]] - I*gc94*FAFourVector[-FourMomentum[Outgoing, 2], 
       Index[Lorentz, 2]])*FAMetricTensor[Index[Lorentz, 1], 
     Index[Lorentz, 2]]*FAPropagatorDenominator[0, FCGV["MZ"]]*
    MatrixTrace[FANonCommutative[MTA + FADiracSlash[
        -FourMomentum[Internal, 1]]], 
     (-I)*gc130R*FANonCommutative[FADiracMatrix[Index[Lorentz, 1]], 
        FAChiralityProjector[-1]] - I*gc130L*FANonCommutative[
        FADiracMatrix[Index[Lorentz, 1]], FAChiralityProjector[1]]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 16, 
   Number == 57], Integral[FourMomentum[Internal, 1]], 
  -(FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
      FCGV["MU"]]]*(I*gc94*FAFourVector[-FourMomentum[Outgoing, 1], 
       Index[Lorentz, 2]] - I*gc94*FAFourVector[-FourMomentum[Outgoing, 2], 
       Index[Lorentz, 2]])*FAMetricTensor[Index[Lorentz, 1], 
     Index[Lorentz, 2]]*FAPropagatorDenominator[0, FCGV["MZ"]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MU"]], (-I)*gc127R*FANonCommutative[FADiracMatrix[
         Index[Lorentz, 1]], FAChiralityProjector[-1]] - 
      I*gc127L*FANonCommutative[FADiracMatrix[Index[Lorentz, 1]], 
        FAChiralityProjector[1]]]*SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 17, 
   Number == 58], Integral[FourMomentum[Internal, 1]], 
  -(FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
      FCGV["MC"]]]*(I*gc94*FAFourVector[-FourMomentum[Outgoing, 1], 
       Index[Lorentz, 2]] - I*gc94*FAFourVector[-FourMomentum[Outgoing, 2], 
       Index[Lorentz, 2]])*FAMetricTensor[Index[Lorentz, 1], 
     Index[Lorentz, 2]]*FAPropagatorDenominator[0, FCGV["MZ"]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MC"]], (-I)*gc127R*FANonCommutative[FADiracMatrix[
         Index[Lorentz, 1]], FAChiralityProjector[-1]] - 
      I*gc127L*FANonCommutative[FADiracMatrix[Index[Lorentz, 1]], 
        FAChiralityProjector[1]]]*SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 18, 
   Number == 59], Integral[FourMomentum[Internal, 1]], 
  -(FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
      FCGV["MT"]]]*(I*gc94*FAFourVector[-FourMomentum[Outgoing, 1], 
       Index[Lorentz, 2]] - I*gc94*FAFourVector[-FourMomentum[Outgoing, 2], 
       Index[Lorentz, 2]])*FAMetricTensor[Index[Lorentz, 1], 
     Index[Lorentz, 2]]*FAPropagatorDenominator[0, FCGV["MZ"]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MT"]], (-I)*gc127R*FANonCommutative[FADiracMatrix[
         Index[Lorentz, 1]], FAChiralityProjector[-1]] - 
      I*gc127L*FANonCommutative[FADiracMatrix[Index[Lorentz, 1]], 
        FAChiralityProjector[1]]]*SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 19, 
   Number == 60], Integral[FourMomentum[Internal, 1]], 
  -(FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
      FCGV["MD"]]]*(I*gc94*FAFourVector[-FourMomentum[Outgoing, 1], 
       Index[Lorentz, 2]] - I*gc94*FAFourVector[-FourMomentum[Outgoing, 2], 
       Index[Lorentz, 2]])*FAMetricTensor[Index[Lorentz, 1], 
     Index[Lorentz, 2]]*FAPropagatorDenominator[0, FCGV["MZ"]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MD"]], (-I)*gc128R*FANonCommutative[FADiracMatrix[
         Index[Lorentz, 1]], FAChiralityProjector[-1]] - 
      I*gc128L*FANonCommutative[FADiracMatrix[Index[Lorentz, 1]], 
        FAChiralityProjector[1]]]*SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 20, 
   Number == 61], Integral[FourMomentum[Internal, 1]], 
  -(FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
      FCGV["MS"]]]*(I*gc94*FAFourVector[-FourMomentum[Outgoing, 1], 
       Index[Lorentz, 2]] - I*gc94*FAFourVector[-FourMomentum[Outgoing, 2], 
       Index[Lorentz, 2]])*FAMetricTensor[Index[Lorentz, 1], 
     Index[Lorentz, 2]]*FAPropagatorDenominator[0, FCGV["MZ"]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MS"]], (-I)*gc128R*FANonCommutative[FADiracMatrix[
         Index[Lorentz, 1]], FAChiralityProjector[-1]] - 
      I*gc128L*FANonCommutative[FADiracMatrix[Index[Lorentz, 1]], 
        FAChiralityProjector[1]]]*SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 21, 
   Number == 62], Integral[FourMomentum[Internal, 1]], 
  -(FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
      FCGV["MB"]]]*(I*gc94*FAFourVector[-FourMomentum[Outgoing, 1], 
       Index[Lorentz, 2]] - I*gc94*FAFourVector[-FourMomentum[Outgoing, 2], 
       Index[Lorentz, 2]])*FAMetricTensor[Index[Lorentz, 1], 
     Index[Lorentz, 2]]*FAPropagatorDenominator[0, FCGV["MZ"]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MB"]], (-I)*gc128R*FANonCommutative[FADiracMatrix[
         Index[Lorentz, 1]], FAChiralityProjector[-1]] - 
      I*gc128L*FANonCommutative[FADiracMatrix[Index[Lorentz, 1]], 
        FAChiralityProjector[1]]]*SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 1, 
   Number == 63], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MW"]]]*((-I)*gc13*FAFourVector[-FourMomentum[Internal, 1], 
      Index[Lorentz, 1]] + I*gc13*FAFourVector[FourMomentum[Internal, 1], 
      Index[Lorentz, 1]])*(I*gc14*FAFourVector[-FourMomentum[Outgoing, 1], 
      Index[Lorentz, 2]] - I*gc14*FAFourVector[-FourMomentum[Outgoing, 2], 
      Index[Lorentz, 2]])*FAMetricTensor[Index[Lorentz, 1], 
    Index[Lorentz, 2]]*FAPropagatorDenominator[0, 0]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 2, 
   Number == 64], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MW"]]]*((-I)*gc93*FAFourVector[-FourMomentum[Internal, 1], 
      Index[Lorentz, 1]] + I*gc93*FAFourVector[FourMomentum[Internal, 1], 
      Index[Lorentz, 1]])*(I*gc94*FAFourVector[-FourMomentum[Outgoing, 1], 
      Index[Lorentz, 2]] - I*gc94*FAFourVector[-FourMomentum[Outgoing, 2], 
      Index[Lorentz, 2]])*FAMetricTensor[Index[Lorentz, 1], 
    Index[Lorentz, 2]]*FAPropagatorDenominator[0, FCGV["MZ"]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 3, Particles == 1, 
   Number == 65], Integral[FourMomentum[Internal, 1]], 
  I*gc31*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MW"]]]*
   FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
   (I*gc14*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 2]] - 
    I*gc14*FAFourVector[-FourMomentum[Outgoing, 2], Index[Lorentz, 2]])*
   FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
   FAPropagatorDenominator[0, 0]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 3, Particles == 2, 
   Number == 66], Integral[FourMomentum[Internal, 1]], 
  I*gc23*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MW"]]]*
   FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
   (I*gc14*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 2]] - 
    I*gc14*FAFourVector[-FourMomentum[Outgoing, 2], Index[Lorentz, 2]])*
   FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
   FAPropagatorDenominator[0, 0]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 3, Particles == 3, 
   Number == 67], Integral[FourMomentum[Internal, 1]], 
  I*gc32*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MW"]]]*
   FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
   (I*gc94*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 2]] - 
    I*gc94*FAFourVector[-FourMomentum[Outgoing, 2], Index[Lorentz, 2]])*
   FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
   FAPropagatorDenominator[0, FCGV["MZ"]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 3, Particles == 4, 
   Number == 68], Integral[FourMomentum[Internal, 1]], 
  I*gc24*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MW"]]]*
   FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
   (I*gc94*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 2]] - 
    I*gc94*FAFourVector[-FourMomentum[Outgoing, 2], Index[Lorentz, 2]])*
   FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
   FAPropagatorDenominator[0, FCGV["MZ"]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 4, Particles == 1, 
   Number == 69], Integral[FourMomentum[Internal, 1]], 
  -(FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
      FCGV["MW"]]]*(I*gc14*FAFourVector[-FourMomentum[Outgoing, 1], 
       Index[Lorentz, 2]] - I*gc14*FAFourVector[-FourMomentum[Outgoing, 2], 
       Index[Lorentz, 2]])*FAMetricTensor[Index[Lorentz, 1], 
     Index[Lorentz, 2]]*FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]]*
    (I*gc63*FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 4]]*
      FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]] - 
     I*gc63*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 3]]*
      FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 4]] - 
     I*gc63*FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
      FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]] + 
     I*gc63*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
      FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]])*
    FAPropagatorDenominator[0, 0])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 4, Particles == 2, 
   Number == 70], Integral[FourMomentum[Internal, 1]], 
  -(FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
      FCGV["MW"]]]*(I*gc94*FAFourVector[-FourMomentum[Outgoing, 1], 
       Index[Lorentz, 2]] - I*gc94*FAFourVector[-FourMomentum[Outgoing, 2], 
       Index[Lorentz, 2]])*FAMetricTensor[Index[Lorentz, 1], 
     Index[Lorentz, 2]]*FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]]*
    (I*gc85*FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 4]]*
      FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]] - 
     I*gc85*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 3]]*
      FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 4]] - 
     I*gc85*FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
      FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]] + 
     I*gc85*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
      FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]])*
    FAPropagatorDenominator[0, FCGV["MZ"]])]]
