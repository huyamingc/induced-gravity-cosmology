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
      FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], Mchi], 
     FAPropagatorDenominator[FourMomentum[Internal, 1] - 
       FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MH"]]]*
    FAScalarProduct[-FourMomentum[Internal, 1], FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]]*
    FAScalarProduct[FourMomentum[Internal, 1], -FourMomentum[Outgoing, 1]]*
    FAScalarProduct[-FourMomentum[Outgoing, 2], -FourMomentum[Internal, 1] + 
      FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 1, Number == 3], 
  Integral[FourMomentum[Internal, 1]], 
  -1/16*(gchi*(cw^2 + sw^2)^6*vev^4*FAMetricTensor[Index[Lorentz, 1], 
      Index[Lorentz, 3]]*FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 5]]*
     FAMetricTensor[Index[Lorentz, 4], Index[Lorentz, 6]]*
     ((1 - xiZ)^3*FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Sqrt[xiZ]*FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
         Sqrt[xiZ]*FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
          FourMomentum[Outgoing, 2], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
          FourMomentum[Outgoing, 2], Sqrt[xiZ]*FCGV["MZ"]]]*
       FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAFourVector[FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
        Index[Lorentz, 6]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1], Index[Lorentz, 5]]*
       FAFourVector[FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
         FourMomentum[Outgoing, 2], Index[Lorentz, 3]]*
       FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1] + 
         FourMomentum[Outgoing, 2], Index[Lorentz, 4]] + 
      (1 - xiZ)^2*FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], Sqrt[xiZ]*FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
         Sqrt[xiZ]*FCGV["MZ"]]]*FAFourVector[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], Index[Lorentz, 6]]*
       FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
        Index[Lorentz, 5]]*FAFourVector[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
        Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 4]]*FAMetricTensor[Index[Lorentz, 1], 
        Index[Lorentz, 2]] + (1 - xiZ)^2*FAFeynAmpDenominator[
        FAPropagatorDenominator[FourMomentum[Internal, 1], FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1], 
         Sqrt[xiZ]*FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], Sqrt[xiZ]*FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
       FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAFourVector[FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
        Index[Lorentz, 6]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1], Index[Lorentz, 5]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]] + 
      (1 - xiZ)*FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], Sqrt[xiZ]*FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
       FAFourVector[FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
        Index[Lorentz, 6]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1], Index[Lorentz, 5]]*
       FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]] + 
      (1 - xiZ)^2*FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Sqrt[xiZ]*FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
          FourMomentum[Outgoing, 2], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
          FourMomentum[Outgoing, 2], Sqrt[xiZ]*FCGV["MZ"]]]*
       FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAFourVector[FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
         FourMomentum[Outgoing, 2], Index[Lorentz, 3]]*
       FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1] + 
         FourMomentum[Outgoing, 2], Index[Lorentz, 4]]*
       FAMetricTensor[Index[Lorentz, 5], Index[Lorentz, 6]] + 
      (1 - xiZ)*FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
         Sqrt[xiZ]*FCGV["MZ"]]]*FAFourVector[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
        Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 4]]*FAMetricTensor[Index[Lorentz, 1], 
        Index[Lorentz, 2]]*FAMetricTensor[Index[Lorentz, 5], 
        Index[Lorentz, 6]] + (1 - xiZ)*FAFeynAmpDenominator[
        FAPropagatorDenominator[FourMomentum[Internal, 1], FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1], 
         Sqrt[xiZ]*FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
       FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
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
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 2, Number == 4], 
  Integral[FourMomentum[Internal, 1]], 
  -1/16*(gchi*vev^4*FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
     FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 5]]*
     FAMetricTensor[Index[Lorentz, 4], Index[Lorentz, 6]]*
     ((1 - xiW)^3*FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Sqrt[xiW]*FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
         Sqrt[xiW]*FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
          FourMomentum[Outgoing, 2], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
          FourMomentum[Outgoing, 2], Sqrt[xiW]*FCGV["MW"]]]*
       FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAFourVector[FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
        Index[Lorentz, 6]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1], Index[Lorentz, 5]]*
       FAFourVector[FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
         FourMomentum[Outgoing, 2], Index[Lorentz, 3]]*
       FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1] + 
         FourMomentum[Outgoing, 2], Index[Lorentz, 4]] + 
      (1 - xiW)^2*FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], Sqrt[xiW]*FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
         Sqrt[xiW]*FCGV["MW"]]]*FAFourVector[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], Index[Lorentz, 6]]*
       FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
        Index[Lorentz, 5]]*FAFourVector[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
        Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 4]]*FAMetricTensor[Index[Lorentz, 1], 
        Index[Lorentz, 2]] + (1 - xiW)^2*FAFeynAmpDenominator[
        FAPropagatorDenominator[FourMomentum[Internal, 1], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1], 
         Sqrt[xiW]*FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], Sqrt[xiW]*FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]]]*
       FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAFourVector[FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
        Index[Lorentz, 6]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1], Index[Lorentz, 5]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]] + 
      (1 - xiW)*FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], Sqrt[xiW]*FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]]]*
       FAFourVector[FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
        Index[Lorentz, 6]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1], Index[Lorentz, 5]]*
       FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]] + 
      (1 - xiW)^2*FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Sqrt[xiW]*FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
          FourMomentum[Outgoing, 2], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
          FourMomentum[Outgoing, 2], Sqrt[xiW]*FCGV["MW"]]]*
       FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAFourVector[FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
         FourMomentum[Outgoing, 2], Index[Lorentz, 3]]*
       FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1] + 
         FourMomentum[Outgoing, 2], Index[Lorentz, 4]]*
       FAMetricTensor[Index[Lorentz, 5], Index[Lorentz, 6]] + 
      (1 - xiW)*FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
         Sqrt[xiW]*FCGV["MW"]]]*FAFourVector[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
        Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 4]]*FAMetricTensor[Index[Lorentz, 1], 
        Index[Lorentz, 2]]*FAMetricTensor[Index[Lorentz, 5], 
        Index[Lorentz, 6]] + (1 - xiW)*FAFeynAmpDenominator[
        FAPropagatorDenominator[FourMomentum[Internal, 1], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1], 
         Sqrt[xiW]*FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]]]*
       FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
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
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 3, Number == 5], 
  Integral[FourMomentum[Internal, 1]], 
  -1/16*(gchi*vev^4*FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
     FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 5]]*
     FAMetricTensor[Index[Lorentz, 4], Index[Lorentz, 6]]*
     ((1 - xiW)^3*FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Sqrt[xiW]*FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
         Sqrt[xiW]*FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
          FourMomentum[Outgoing, 2], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
          FourMomentum[Outgoing, 2], Sqrt[xiW]*FCGV["MW"]]]*
       FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAFourVector[FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
        Index[Lorentz, 6]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1], Index[Lorentz, 5]]*
       FAFourVector[FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
         FourMomentum[Outgoing, 2], Index[Lorentz, 3]]*
       FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1] + 
         FourMomentum[Outgoing, 2], Index[Lorentz, 4]] + 
      (1 - xiW)^2*FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], Sqrt[xiW]*FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
         Sqrt[xiW]*FCGV["MW"]]]*FAFourVector[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], Index[Lorentz, 6]]*
       FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
        Index[Lorentz, 5]]*FAFourVector[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
        Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 4]]*FAMetricTensor[Index[Lorentz, 1], 
        Index[Lorentz, 2]] + (1 - xiW)^2*FAFeynAmpDenominator[
        FAPropagatorDenominator[FourMomentum[Internal, 1], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1], 
         Sqrt[xiW]*FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], Sqrt[xiW]*FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]]]*
       FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAFourVector[FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
        Index[Lorentz, 6]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1], Index[Lorentz, 5]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]] + 
      (1 - xiW)*FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], Sqrt[xiW]*FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]]]*
       FAFourVector[FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
        Index[Lorentz, 6]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1], Index[Lorentz, 5]]*
       FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]] + 
      (1 - xiW)^2*FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Sqrt[xiW]*FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
          FourMomentum[Outgoing, 2], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
          FourMomentum[Outgoing, 2], Sqrt[xiW]*FCGV["MW"]]]*
       FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAFourVector[FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
         FourMomentum[Outgoing, 2], Index[Lorentz, 3]]*
       FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1] + 
         FourMomentum[Outgoing, 2], Index[Lorentz, 4]]*
       FAMetricTensor[Index[Lorentz, 5], Index[Lorentz, 6]] + 
      (1 - xiW)*FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
         Sqrt[xiW]*FCGV["MW"]]]*FAFourVector[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
        Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 4]]*FAMetricTensor[Index[Lorentz, 1], 
        Index[Lorentz, 2]]*FAMetricTensor[Index[Lorentz, 5], 
        Index[Lorentz, 6]] + (1 - xiW)*FAFeynAmpDenominator[
        FAPropagatorDenominator[FourMomentum[Internal, 1], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1], 
         Sqrt[xiW]*FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]]]*
       FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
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
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 1, Number == 6], 
  Integral[FourMomentum[Internal, 1]], 
  -3*gc3*lam*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MH"]], FAPropagatorDenominator[
     FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
      FourMomentum[Outgoing, 2], FCGV["MH"]]]*
   FAScalarProduct[-FourMomentum[Internal, 1], FourMomentum[Internal, 1] - 
     FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 1, Number == 7], 
  Integral[FourMomentum[Internal, 1]], 
  -1/16*(gchi*(cw^2 + sw^2)^4*vev^2*FAMetricTensor[Index[Lorentz, 1], 
      Index[Lorentz, 3]]*FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 4]]*
     ((1 - xiZ)^2*FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Sqrt[xiZ]*FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
         Sqrt[xiZ]*FCGV["MZ"]]]*FAFourVector[-FourMomentum[Internal, 1], 
        Index[Lorentz, 1]]*FAFourVector[FourMomentum[Internal, 1], 
        Index[Lorentz, 2]]*FAFourVector[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
        Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 4]] + (1 - xiZ)*FAFeynAmpDenominator[
        FAPropagatorDenominator[FourMomentum[Internal, 1], FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
         Sqrt[xiZ]*FCGV["MZ"]]]*FAFourVector[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
        Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 4]]*FAMetricTensor[Index[Lorentz, 1], 
        Index[Lorentz, 2]] + (1 - xiZ)*FAFeynAmpDenominator[
        FAPropagatorDenominator[FourMomentum[Internal, 1], FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1], 
         Sqrt[xiZ]*FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
          FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
       FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MZ"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
       FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]])*FCGV["EL"]^4)/
    (cw^4*sw^4)], FAFeynAmp[GraphID[Topology == 1, Generic == 2, 
   Particles == 2, Number == 8], Integral[FourMomentum[Internal, 1]], 
  -1/8*(gchi*vev^2*FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
     FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 4]]*
     ((1 - xiW)^2*FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Sqrt[xiW]*FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
         Sqrt[xiW]*FCGV["MW"]]]*FAFourVector[-FourMomentum[Internal, 1], 
        Index[Lorentz, 1]]*FAFourVector[FourMomentum[Internal, 1], 
        Index[Lorentz, 2]]*FAFourVector[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
        Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 4]] + (1 - xiW)*FAFeynAmpDenominator[
        FAPropagatorDenominator[FourMomentum[Internal, 1], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
         Sqrt[xiW]*FCGV["MW"]]]*FAFourVector[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
        Index[Lorentz, 3]]*FAFourVector[-FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 4]]*FAMetricTensor[Index[Lorentz, 1], 
        Index[Lorentz, 2]] + (1 - xiW)*FAFeynAmpDenominator[
        FAPropagatorDenominator[FourMomentum[Internal, 1], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1], 
         Sqrt[xiW]*FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
          FourMomentum[Outgoing, 2], FCGV["MW"]]]*
       FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
          FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MW"]]]*
       FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]])*FCGV["EL"]^4)/
    sw^4], FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 1, 
   Number == 9], Integral[FourMomentum[Internal, 1]], 
  -1/8*(gchi*(cw^2 + sw^2)^4*vev^2*FAMetricTensor[Index[Lorentz, 1], 
      Index[Lorentz, 3]]*FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 4]]*
     ((1 - xiZ)^2*FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Sqrt[xiZ]*FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 1], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
         Sqrt[xiZ]*FCGV["MZ"]]]*FAFourVector[-FourMomentum[Internal, 1], 
        Index[Lorentz, 1]]*FAFourVector[FourMomentum[Internal, 1], 
        Index[Lorentz, 2]]*FAFourVector[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], Index[Lorentz, 4]]*
       FAFourVector[FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
        Index[Lorentz, 3]] + (1 - xiZ)*FAFeynAmpDenominator[
        FAPropagatorDenominator[FourMomentum[Internal, 1], FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 1], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
         Sqrt[xiZ]*FCGV["MZ"]]]*FAFourVector[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], Index[Lorentz, 4]]*
       FAFourVector[FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
        Index[Lorentz, 3]]*FAMetricTensor[Index[Lorentz, 1], 
        Index[Lorentz, 2]] + (1 - xiZ)*FAFeynAmpDenominator[
        FAPropagatorDenominator[FourMomentum[Internal, 1], FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1], 
         Sqrt[xiZ]*FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], FCGV["MZ"]]]*
       FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MZ"]], FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 1], FCGV["MZ"]]]*FAMetricTensor[
        Index[Lorentz, 1], Index[Lorentz, 2]]*FAMetricTensor[
        Index[Lorentz, 3], Index[Lorentz, 4]])*FCGV["EL"]^4)/(cw^4*sw^4)], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 2, 
   Number == 10], Integral[FourMomentum[Internal, 1]], 
  -1/4*(gchi*vev^2*FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
     FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 4]]*
     ((1 - xiW)^2*FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Sqrt[xiW]*FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
         Sqrt[xiW]*FCGV["MW"]]]*FAFourVector[-FourMomentum[Internal, 1], 
        Index[Lorentz, 1]]*FAFourVector[FourMomentum[Internal, 1], 
        Index[Lorentz, 2]]*FAFourVector[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], Index[Lorentz, 4]]*
       FAFourVector[FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
        Index[Lorentz, 3]] + (1 - xiW)*FAFeynAmpDenominator[
        FAPropagatorDenominator[FourMomentum[Internal, 1], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
         Sqrt[xiW]*FCGV["MW"]]]*FAFourVector[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], Index[Lorentz, 4]]*
       FAFourVector[FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
        Index[Lorentz, 3]]*FAMetricTensor[Index[Lorentz, 1], 
        Index[Lorentz, 2]] + (1 - xiW)*FAFeynAmpDenominator[
        FAPropagatorDenominator[FourMomentum[Internal, 1], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1], 
         Sqrt[xiW]*FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], FCGV["MW"]]]*
       FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 1], FCGV["MW"]]]*FAMetricTensor[
        Index[Lorentz, 1], Index[Lorentz, 2]]*FAMetricTensor[
        Index[Lorentz, 3], Index[Lorentz, 4]])*FCGV["EL"]^4)/sw^4], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 1, 
   Number == 11], Integral[FourMomentum[Internal, 1]], 
  -1/8*(gchi*(cw^2 + sw^2)^4*vev^2*FAMetricTensor[Index[Lorentz, 1], 
      Index[Lorentz, 3]]*FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 4]]*
     ((1 - xiZ)^2*FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Sqrt[xiZ]*FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 2], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], 
         Sqrt[xiZ]*FCGV["MZ"]]]*FAFourVector[-FourMomentum[Internal, 1], 
        Index[Lorentz, 1]]*FAFourVector[FourMomentum[Internal, 1], 
        Index[Lorentz, 2]]*FAFourVector[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 2], Index[Lorentz, 4]]*
       FAFourVector[FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 3]] + (1 - xiZ)*FAFeynAmpDenominator[
        FAPropagatorDenominator[FourMomentum[Internal, 1], FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 2], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], 
         Sqrt[xiZ]*FCGV["MZ"]]]*FAFourVector[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 2], Index[Lorentz, 4]]*
       FAFourVector[FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 3]]*FAMetricTensor[Index[Lorentz, 1], 
        Index[Lorentz, 2]] + (1 - xiZ)*FAFeynAmpDenominator[
        FAPropagatorDenominator[FourMomentum[Internal, 1], FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1], 
         Sqrt[xiZ]*FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
       FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MZ"]], FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 2], FCGV["MZ"]]]*FAMetricTensor[
        Index[Lorentz, 1], Index[Lorentz, 2]]*FAMetricTensor[
        Index[Lorentz, 3], Index[Lorentz, 4]])*FCGV["EL"]^4)/(cw^4*sw^4)], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 2, 
   Number == 12], Integral[FourMomentum[Internal, 1]], 
  -1/4*(gchi*vev^2*FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
     FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 4]]*
     ((1 - xiW)^2*FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Sqrt[xiW]*FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 2], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], 
         Sqrt[xiW]*FCGV["MW"]]]*FAFourVector[-FourMomentum[Internal, 1], 
        Index[Lorentz, 1]]*FAFourVector[FourMomentum[Internal, 1], 
        Index[Lorentz, 2]]*FAFourVector[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 2], Index[Lorentz, 4]]*
       FAFourVector[FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 3]] + (1 - xiW)*FAFeynAmpDenominator[
        FAPropagatorDenominator[FourMomentum[Internal, 1], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 2], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], 
         Sqrt[xiW]*FCGV["MW"]]]*FAFourVector[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 2], Index[Lorentz, 4]]*
       FAFourVector[FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 3]]*FAMetricTensor[Index[Lorentz, 1], 
        Index[Lorentz, 2]] + (1 - xiW)*FAFeynAmpDenominator[
        FAPropagatorDenominator[FourMomentum[Internal, 1], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1], 
         Sqrt[xiW]*FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], FCGV["MW"]]]*
       FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 2], FCGV["MW"]]]*FAMetricTensor[
        Index[Lorentz, 1], Index[Lorentz, 2]]*FAMetricTensor[
        Index[Lorentz, 3], Index[Lorentz, 4]])*FCGV["EL"]^4)/sw^4]]
