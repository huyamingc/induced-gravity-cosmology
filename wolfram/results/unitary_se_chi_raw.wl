FAFeynAmpList[Process -> {{S[100], FourMomentum[Incoming, 1], Mchi, {}}} -> 
    {{S[100], FourMomentum[Outgoing, 1], Mchi, {}}}, Model -> {"SMchiU_FA"}, 
  GenericModel -> {"SMchiU_FA"}, AmplitudeLevel -> {Particles}, 
  ExcludeParticles -> {}, ExcludeFieldPoints -> {}, LastSelections -> {}][
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 1, Number == 1], 
  Integral[FourMomentum[Internal, 1]], 
  (gc3^2*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MH"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MH"]]]*
    FAScalarProduct[-FourMomentum[Internal, 1], FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1]]*FAScalarProduct[FourMomentum[Internal, 1], 
     -FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1]])/2], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 1, Number == 2], 
  Integral[FourMomentum[Internal, 1]], 
  (gchi^2*(cw^2 + sw^2)^4*vev^4*FAMetricTensor[Index[Lorentz, 1], 
     Index[Lorentz, 3]]*FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 4]]*
    (Infinity*FAFeynAmpDenominator[FAPropagatorDenominator[
        FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1], Infinity*FCGV["MZ"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], FCGV["MZ"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
        Infinity*FCGV["MZ"]]]*FAFourVector[-FourMomentum[Internal, 1], 
       Index[Lorentz, 1]]*FAFourVector[FourMomentum[Internal, 1], 
       Index[Lorentz, 2]]*FAFourVector[FourMomentum[Internal, 1] - 
        FourMomentum[Outgoing, 1], Index[Lorentz, 3]]*
      FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
       Index[Lorentz, 4]] + -Infinity*FAFeynAmpDenominator[
       FAPropagatorDenominator[FourMomentum[Internal, 1], FCGV["MZ"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], FCGV["MZ"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
        Infinity*FCGV["MZ"]]]*FAFourVector[FourMomentum[Internal, 1] - 
        FourMomentum[Outgoing, 1], Index[Lorentz, 3]]*
      FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
       Index[Lorentz, 4]]*FAMetricTensor[Index[Lorentz, 1], 
       Index[Lorentz, 2]] + -Infinity*FAFeynAmpDenominator[
       FAPropagatorDenominator[FourMomentum[Internal, 1], FCGV["MZ"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1], 
        Infinity*FCGV["MZ"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MZ"]]]*
      FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
      FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
      FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]] + 
     FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
        FCGV["MZ"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], FCGV["MZ"]]]*FAMetricTensor[
       Index[Lorentz, 1], Index[Lorentz, 2]]*FAMetricTensor[
       Index[Lorentz, 3], Index[Lorentz, 4]])*FCGV["EL"]^4)/(32*cw^4*sw^4)], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 2, Number == 3], 
  Integral[FourMomentum[Internal, 1]], 
  (gchi^2*vev^4*FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
    FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 4]]*
    (Infinity*FAFeynAmpDenominator[FAPropagatorDenominator[
        FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1], Infinity*FCGV["MW"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
        Infinity*FCGV["MW"]]]*FAFourVector[-FourMomentum[Internal, 1], 
       Index[Lorentz, 1]]*FAFourVector[FourMomentum[Internal, 1], 
       Index[Lorentz, 2]]*FAFourVector[FourMomentum[Internal, 1] - 
        FourMomentum[Outgoing, 1], Index[Lorentz, 3]]*
      FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
       Index[Lorentz, 4]] + -Infinity*FAFeynAmpDenominator[
       FAPropagatorDenominator[FourMomentum[Internal, 1], FCGV["MW"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
        Infinity*FCGV["MW"]]]*FAFourVector[FourMomentum[Internal, 1] - 
        FourMomentum[Outgoing, 1], Index[Lorentz, 3]]*
      FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
       Index[Lorentz, 4]]*FAMetricTensor[Index[Lorentz, 1], 
       Index[Lorentz, 2]] + -Infinity*FAFeynAmpDenominator[
       FAPropagatorDenominator[FourMomentum[Internal, 1], FCGV["MW"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1], 
        Infinity*FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]]]*
      FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
      FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
      FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]] + 
     FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
        FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], FCGV["MW"]]]*FAMetricTensor[
       Index[Lorentz, 1], Index[Lorentz, 2]]*FAMetricTensor[
       Index[Lorentz, 3], Index[Lorentz, 4]])*FCGV["EL"]^4)/(16*sw^4)]]
