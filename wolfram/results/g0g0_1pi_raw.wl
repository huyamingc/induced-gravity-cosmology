FAFeynAmpList[Process -> {{S[100], FourMomentum[Incoming, 1], Mchi, {}}} -> 
    {{S[2], FourMomentum[Outgoing, 1], FCGV["MZ"], {}}, 
     {S[2], FourMomentum[Outgoing, 2], FCGV["MZ"], {}}}, 
  Model -> {"SMchi_FA"}, GenericModel -> {"SMchi_FA"}, 
  AmplitudeLevel -> {Particles}, ExcludeParticles -> {}, 
  ExcludeFieldPoints -> {}, LastSelections -> {}][
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 1, Number == 1], 
  Integral[FourMomentum[Internal, 1]], 
  -(gc16*gc7^2*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MH"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MZ"]], 
     FAPropagatorDenominator[FourMomentum[Internal, 1] - 
       FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MH"]]]*
    FAScalarProduct[-FourMomentum[Internal, 1], FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 2, Number == 2], 
  Integral[FourMomentum[Internal, 1]], 
  -(gc12*gc7^2*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MH"]], 
     FAPropagatorDenominator[FourMomentum[Internal, 1] - 
       FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
    FAScalarProduct[-FourMomentum[Internal, 1], FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 3, Number == 3], 
  Integral[FourMomentum[Internal, 1]], 
  -(gc12^3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], Mchi], 
     FAPropagatorDenominator[FourMomentum[Internal, 1] - 
       FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
    FAScalarProduct[-FourMomentum[Internal, 1], FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]]*
    FAScalarProduct[FourMomentum[Internal, 1], -FourMomentum[Outgoing, 1]]*
    FAScalarProduct[-FourMomentum[Outgoing, 2], -FourMomentum[Internal, 1] + 
      FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 1, Number == 4], 
  Integral[FourMomentum[Internal, 1]], 
  -(gc16*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MH"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MZ"]], 
     FAPropagatorDenominator[FourMomentum[Internal, 1] - 
       FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MH"]]]*
    (gc90*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]] + 
     gc90*FAFourVector[FourMomentum[Outgoing, 1], Index[Lorentz, 1]])*
    (gc90*FAFourVector[FourMomentum[Outgoing, 2], Index[Lorentz, 2]] + 
     gc90*FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 
         1] + FourMomentum[Outgoing, 2], Index[Lorentz, 2]])*
    FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
    FAScalarProduct[-FourMomentum[Internal, 1], FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 2, Number == 5], 
  Integral[FourMomentum[Internal, 1]], 
  -(gc15*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
     FAPropagatorDenominator[FourMomentum[Internal, 1] - 
       FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]]]*
    (I*gc58*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]] - 
     I*gc58*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 1]])*
    ((-I)*gc70*FAFourVector[-FourMomentum[Outgoing, 2], Index[Lorentz, 2]] + 
     I*gc70*FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 
         1] + FourMomentum[Outgoing, 2], Index[Lorentz, 2]])*
    FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
    FAScalarProduct[-FourMomentum[Internal, 1], FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 3, Number == 6], 
  Integral[FourMomentum[Internal, 1]], 
  -(gc15*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
     FAPropagatorDenominator[FourMomentum[Internal, 1] - 
       FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]]]*
    (I*gc70*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]] - 
     I*gc70*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 1]])*
    ((-I)*gc58*FAFourVector[-FourMomentum[Outgoing, 2], Index[Lorentz, 2]] + 
     I*gc58*FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 
         1] + FourMomentum[Outgoing, 2], Index[Lorentz, 2]])*
    FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
    FAScalarProduct[-FourMomentum[Internal, 1], FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 3, Particles == 1, Number == 7], 
  Integral[FourMomentum[Internal, 1]], 
  gc7*gc92*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
     FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MH"]], 
    FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
   FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
   (gc90*FAFourVector[FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
      Index[Lorentz, 2]] + gc90*FAFourVector[FourMomentum[Outgoing, 2], 
      Index[Lorentz, 2]])*FAMetricTensor[Index[Lorentz, 1], 
    Index[Lorentz, 2]]], FAFeynAmp[GraphID[Topology == 1, Generic == 3, 
   Particles == 2, Number == 8], Integral[FourMomentum[Internal, 1]], 
  gc12*gc92^2*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
     FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], Mchi], 
    FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
   FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]]*
   FAFourVector[-FourMomentum[Outgoing, 2], Index[Lorentz, 2]]*
   FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
   FAScalarProduct[FourMomentum[Internal, 1], -FourMomentum[Outgoing, 1]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 4, Particles == 1, Number == 9], 
  Integral[FourMomentum[Internal, 1]], 
  gc7*gc92*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
     FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MH"]], 
    FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
   (gc90*FAFourVector[FourMomentum[Outgoing, 1], Index[Lorentz, 2]] + 
    gc90*FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
      Index[Lorentz, 2]])*FAFourVector[-FourMomentum[Internal, 1] + 
     FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
    Index[Lorentz, 1]]*FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 4, Particles == 2, 
   Number == 10], Integral[FourMomentum[Internal, 1]], 
  gc12*gc92^2*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
     FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], Mchi], 
    FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
   FAFourVector[FourMomentum[Outgoing, 1], Index[Lorentz, 2]]*
   FAFourVector[FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
     FourMomentum[Outgoing, 2], Index[Lorentz, 1]]*
   FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
   FAScalarProduct[-FourMomentum[Outgoing, 2], -FourMomentum[Internal, 1] + 
     FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 5, Particles == 1, 
   Number == 11], Integral[FourMomentum[Internal, 1]], 
  -1/4*(gchi*(cw^2 + sw^2)^2*vev^2*FAFeynAmpDenominator[
      FAPropagatorDenominator[FourMomentum[Internal, 1], FCGV["MZ"]], 
      FAPropagatorDenominator[FourMomentum[Internal, 1] - 
        FourMomentum[Outgoing, 1], FCGV["MH"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
        FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
     (gc90*FAFourVector[FourMomentum[Outgoing, 1], Index[Lorentz, 2]] + 
      gc90*FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 
          1], Index[Lorentz, 2]])*
     (gc90*FAFourVector[FourMomentum[Internal, 1] - FourMomentum[Outgoing, 
          1], Index[Lorentz, 4]] + gc90*FAFourVector[FourMomentum[Outgoing, 
         2], Index[Lorentz, 4]])*FAMetricTensor[Index[Lorentz, 1], 
      Index[Lorentz, 2]]*FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
     FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]]*FCGV["EL"]^2)/
    (cw^2*sw^2)], FAFeynAmp[GraphID[Topology == 1, Generic == 5, 
   Particles == 2, Number == 12], Integral[FourMomentum[Internal, 1]], 
  -1/4*(gc92^2*gchi*(cw^2 + sw^2)^2*vev^2*FAFeynAmpDenominator[
      FAPropagatorDenominator[FourMomentum[Internal, 1], FCGV["MZ"]], 
      FAPropagatorDenominator[FourMomentum[Internal, 1] - 
        FourMomentum[Outgoing, 1], Mchi], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
        FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
     FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 2]]*
     FAFourVector[-FourMomentum[Outgoing, 2], Index[Lorentz, 4]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
     FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]]*FCGV["EL"]^2)/
    (cw^2*sw^2)], FAFeynAmp[GraphID[Topology == 1, Generic == 5, 
   Particles == 3, Number == 13], Integral[FourMomentum[Internal, 1]], 
  -1/4*(gchi*vev^2*FAFeynAmpDenominator[FAPropagatorDenominator[
       FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
      FAPropagatorDenominator[FourMomentum[Internal, 1] - 
        FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]]]*
     ((-I)*gc70*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 2]] + 
      I*gc70*FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 
          1], Index[Lorentz, 2]])*
     (I*gc58*FAFourVector[FourMomentum[Internal, 1] - FourMomentum[Outgoing, 
          1], Index[Lorentz, 4]] - I*gc58*FAFourVector[
        -FourMomentum[Outgoing, 2], Index[Lorentz, 4]])*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
     FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]]*FCGV["EL"]^2)/
    sw^2], FAFeynAmp[GraphID[Topology == 1, Generic == 5, Particles == 4, 
   Number == 14], Integral[FourMomentum[Internal, 1]], 
  -1/4*(gchi*vev^2*FAFeynAmpDenominator[FAPropagatorDenominator[
       FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
      FAPropagatorDenominator[FourMomentum[Internal, 1] - 
        FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]]]*
     ((-I)*gc58*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 2]] + 
      I*gc58*FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 
          1], Index[Lorentz, 2]])*
     (I*gc70*FAFourVector[FourMomentum[Internal, 1] - FourMomentum[Outgoing, 
          1], Index[Lorentz, 4]] - I*gc70*FAFourVector[
        -FourMomentum[Outgoing, 2], Index[Lorentz, 4]])*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
     FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]]*FCGV["EL"]^2)/
    sw^2], FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 1, 
   Number == 15], Integral[FourMomentum[Internal, 1]], 
  -(gc16*lam*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MH"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
       FourMomentum[Outgoing, 2], FCGV["MH"]]]*
    FAScalarProduct[-FourMomentum[Internal, 1], FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 2, 
   Number == 16], Integral[FourMomentum[Internal, 1]], 
  -3*gc12*lam*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
     FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
      FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
   FAScalarProduct[-FourMomentum[Internal, 1], FourMomentum[Internal, 1] - 
     FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 3, 
   Number == 17], Integral[FourMomentum[Internal, 1]], 
  -2*gc15*lam*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
     FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
      FourMomentum[Outgoing, 2], FCGV["MW"]]]*
   FAScalarProduct[-FourMomentum[Internal, 1], FourMomentum[Internal, 1] - 
     FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 1, 
   Number == 18], Integral[FourMomentum[Internal, 1]], 
  -1/16*(gchi*(cw^2 + sw^2)^4*vev^2*FAFeynAmpDenominator[
      FAPropagatorDenominator[FourMomentum[Internal, 1], FCGV["MZ"]], 
      FAPropagatorDenominator[FourMomentum[Internal, 1] - 
        FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
     FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 4]]*
     FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]]*FCGV["EL"]^4)/
    (cw^4*sw^4)], FAFeynAmp[GraphID[Topology == 1, Generic == 2, 
   Particles == 2, Number == 19], Integral[FourMomentum[Internal, 1]], 
  -1/8*(gchi*vev^2*FAFeynAmpDenominator[FAPropagatorDenominator[
       FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
        FourMomentum[Outgoing, 2], FCGV["MW"]]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
     FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
     FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 4]]*
     FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]]*FCGV["EL"]^4)/
    sw^4], FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 1, 
   Number == 20], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MH"]], FAPropagatorDenominator[FourMomentum[Internal, 1] + 
      FourMomentum[Outgoing, 1], FCGV["MZ"]]]*
   (gc90*FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]] + 
    gc90*FAFourVector[FourMomentum[Outgoing, 1], Index[Lorentz, 1]])*
   (gc91*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]] + 
    gc91*FAFourVector[FourMomentum[Outgoing, 2], Index[Lorentz, 2]])*
   FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 2, 
   Number == 21], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1] + 
      FourMomentum[Outgoing, 1], FCGV["MW"]]]*
   (I*gc70*FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]] - 
    I*gc70*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 1]])*
   (I*gc59*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]] - 
    I*gc59*FAFourVector[-FourMomentum[Outgoing, 2], Index[Lorentz, 2]])*
   FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 3, 
   Number == 22], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1] + 
      FourMomentum[Outgoing, 1], FCGV["MW"]]]*
   (I*gc58*FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]] - 
    I*gc58*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 1]])*
   (I*gc71*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]] - 
    I*gc71*FAFourVector[-FourMomentum[Outgoing, 2], Index[Lorentz, 2]])*
   FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 1, 
   Number == 23], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MH"]], FAPropagatorDenominator[FourMomentum[Internal, 1] + 
      FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
   (gc91*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]] + 
    gc91*FAFourVector[FourMomentum[Outgoing, 1], Index[Lorentz, 2]])*
   (gc90*FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]] + 
    gc90*FAFourVector[FourMomentum[Outgoing, 2], Index[Lorentz, 1]])*
   FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 2, 
   Number == 24], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1] + 
      FourMomentum[Outgoing, 2], FCGV["MW"]]]*
   (I*gc59*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]] - 
    I*gc59*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 2]])*
   (I*gc70*FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]] - 
    I*gc70*FAFourVector[-FourMomentum[Outgoing, 2], Index[Lorentz, 1]])*
   FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 3, 
   Number == 25], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1] + 
      FourMomentum[Outgoing, 2], FCGV["MW"]]]*
   (I*gc71*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]] - 
    I*gc71*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 2]])*
   (I*gc58*FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]] - 
    I*gc58*FAFourVector[-FourMomentum[Outgoing, 2], Index[Lorentz, 1]])*
   FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]]]
