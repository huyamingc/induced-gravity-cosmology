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
     FourMomentum[Internal, 1], FCGV["MH"]]]*FAPropagatorDenominator[
    FourMomentum[Outgoing, 2], FCGV["MH"]]*FAScalarProduct[
    -FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 1, Number == 4], 
  Integral[FourMomentum[Internal, 1]], 
  -1/4*(gc3*(cw^2 + sw^2)^2*FAMetricTensor[Index[Lorentz, 1], 
      Index[Lorentz, 2]]*(-Infinity*FAFeynAmpDenominator[
        FAPropagatorDenominator[FourMomentum[Internal, 1], FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1], 
         Infinity*FCGV["MZ"]]]*FAFourVector[-FourMomentum[Internal, 1], 
        Index[Lorentz, 1]]*FAFourVector[FourMomentum[Internal, 1], 
        Index[Lorentz, 2]]*FAPropagatorDenominator[FourMomentum[Outgoing, 2], 
        FCGV["MH"]] + FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MZ"]]]*FAMetricTensor[
        Index[Lorentz, 1], Index[Lorentz, 2]]*FAPropagatorDenominator[
        FourMomentum[Outgoing, 2], FCGV["MH"]])*FAScalarProduct[
      -FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*FCGV["EL"]^2)/
    (cw^2*sw^2)], FAFeynAmp[GraphID[Topology == 1, Generic == 2, 
   Particles == 2, Number == 5], Integral[FourMomentum[Internal, 1]], 
  -1/2*(gc3*FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
     (-Infinity*FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Infinity*FCGV["MW"]]]*
       FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MW"]]]*FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
       FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]])*
     FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
     FCGV["EL"]^2)/sw^2], FAFeynAmp[GraphID[Topology == 1, Generic == 1, 
   Particles == 1, Number == 6], Integral[FourMomentum[Internal, 1]], 
  -3*gc3*lam*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MH"]]]*FAPropagatorDenominator[
    FourMomentum[Outgoing, 1], FCGV["MH"]]*FAScalarProduct[
    -FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 1, Number == 7], 
  Integral[FourMomentum[Internal, 1]], 
  -1/4*(gc3*(cw^2 + sw^2)^2*FAMetricTensor[Index[Lorentz, 1], 
      Index[Lorentz, 2]]*(-Infinity*FAFeynAmpDenominator[
        FAPropagatorDenominator[FourMomentum[Internal, 1], FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1], 
         Infinity*FCGV["MZ"]]]*FAFourVector[-FourMomentum[Internal, 1], 
        Index[Lorentz, 1]]*FAFourVector[FourMomentum[Internal, 1], 
        Index[Lorentz, 2]]*FAPropagatorDenominator[FourMomentum[Outgoing, 1], 
        FCGV["MH"]] + FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MZ"]]]*FAMetricTensor[
        Index[Lorentz, 1], Index[Lorentz, 2]]*FAPropagatorDenominator[
        FourMomentum[Outgoing, 1], FCGV["MH"]])*FAScalarProduct[
      -FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*FCGV["EL"]^2)/
    (cw^2*sw^2)], FAFeynAmp[GraphID[Topology == 1, Generic == 2, 
   Particles == 2, Number == 8], Integral[FourMomentum[Internal, 1]], 
  -1/2*(gc3*FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
     (-Infinity*FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Infinity*FCGV["MW"]]]*
       FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MW"]]]*FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
       FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]])*
     FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
     FCGV["EL"]^2)/sw^2], FAFeynAmp[GraphID[Topology == 1, Generic == 1, 
   Particles == 1, Number == 9], Integral[FourMomentum[Internal, 1]], 
  -3*gc3*lam*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MH"]], FAPropagatorDenominator[
     FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
      FourMomentum[Outgoing, 2], FCGV["MH"]]]*
   FAScalarProduct[-FourMomentum[Internal, 1], FourMomentum[Internal, 1] - 
     FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 1, 
   Number == 10], Integral[FourMomentum[Internal, 1]], 
  (-I)*gc2*gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], Me]]*FAPropagatorDenominator[0, FCGV["MH"]]*
   FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]]*
   FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
   MatrixTrace[FANonCommutative[Me + FADiracSlash[
       -FourMomentum[Internal, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[1, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc8R[1, 1]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 2, 
   Number == 11], Integral[FourMomentum[Internal, 1]], 
  (-I)*gc2*gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], MMU]]*FAPropagatorDenominator[0, FCGV["MH"]]*
   FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]]*
   FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
   MatrixTrace[FANonCommutative[MMU + FADiracSlash[
       -FourMomentum[Internal, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[2, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc8R[2, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 3, 
   Number == 12], Integral[FourMomentum[Internal, 1]], 
  (-I)*gc2*gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], MTA]]*FAPropagatorDenominator[0, FCGV["MH"]]*
   FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]]*
   FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
   MatrixTrace[FANonCommutative[MTA + FADiracSlash[
       -FourMomentum[Internal, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[3, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc8R[3, 3]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 4, 
   Number == 13], Integral[FourMomentum[Internal, 1]], 
  (-I)*gc2*gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MU"]]]*FAPropagatorDenominator[0, 
    FCGV["MH"]]*FAPropagatorDenominator[FourMomentum[Outgoing, 2], 
    FCGV["MH"]]*FAScalarProduct[-FourMomentum[Outgoing, 1], 
    -FourMomentum[Outgoing, 2]]*MatrixTrace[FANonCommutative[
     FADiracSlash[-FourMomentum[Internal, 1]] + FCGV["MU"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[1, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc9R[1, 1]]*
   SumOver[Index[Colour, 4], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 5, 
   Number == 14], Integral[FourMomentum[Internal, 1]], 
  (-I)*gc2*gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MC"]]]*FAPropagatorDenominator[0, 
    FCGV["MH"]]*FAPropagatorDenominator[FourMomentum[Outgoing, 2], 
    FCGV["MH"]]*FAScalarProduct[-FourMomentum[Outgoing, 1], 
    -FourMomentum[Outgoing, 2]]*MatrixTrace[FANonCommutative[
     FADiracSlash[-FourMomentum[Internal, 1]] + FCGV["MC"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[2, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc9R[2, 2]]*
   SumOver[Index[Colour, 4], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 6, 
   Number == 15], Integral[FourMomentum[Internal, 1]], 
  (-I)*gc2*gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MT"]]]*FAPropagatorDenominator[0, 
    FCGV["MH"]]*FAPropagatorDenominator[FourMomentum[Outgoing, 2], 
    FCGV["MH"]]*FAScalarProduct[-FourMomentum[Outgoing, 1], 
    -FourMomentum[Outgoing, 2]]*MatrixTrace[FANonCommutative[
     FADiracSlash[-FourMomentum[Internal, 1]] + FCGV["MT"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[3, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc9R[3, 3]]*
   SumOver[Index[Colour, 4], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 7, 
   Number == 16], Integral[FourMomentum[Internal, 1]], 
  (-I)*gc2*gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MD"]]]*FAPropagatorDenominator[0, 
    FCGV["MH"]]*FAPropagatorDenominator[FourMomentum[Outgoing, 2], 
    FCGV["MH"]]*FAScalarProduct[-FourMomentum[Outgoing, 1], 
    -FourMomentum[Outgoing, 2]]*MatrixTrace[FANonCommutative[
     FADiracSlash[-FourMomentum[Internal, 1]] + FCGV["MD"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[1, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc7R[1, 1]]*
   SumOver[Index[Colour, 4], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 8, 
   Number == 17], Integral[FourMomentum[Internal, 1]], 
  (-I)*gc2*gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MS"]]]*FAPropagatorDenominator[0, 
    FCGV["MH"]]*FAPropagatorDenominator[FourMomentum[Outgoing, 2], 
    FCGV["MH"]]*FAScalarProduct[-FourMomentum[Outgoing, 1], 
    -FourMomentum[Outgoing, 2]]*MatrixTrace[FANonCommutative[
     FADiracSlash[-FourMomentum[Internal, 1]] + FCGV["MS"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[2, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc7R[2, 2]]*
   SumOver[Index[Colour, 4], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 9, 
   Number == 18], Integral[FourMomentum[Internal, 1]], 
  (-I)*gc2*gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MB"]]]*FAPropagatorDenominator[0, 
    FCGV["MH"]]*FAPropagatorDenominator[FourMomentum[Outgoing, 2], 
    FCGV["MH"]]*FAScalarProduct[-FourMomentum[Outgoing, 1], 
    -FourMomentum[Outgoing, 2]]*MatrixTrace[FANonCommutative[
     FADiracSlash[-FourMomentum[Internal, 1]] + FCGV["MB"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[3, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc7R[3, 3]]*
   SumOver[Index[Colour, 4], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 1, 
   Number == 19], Integral[FourMomentum[Internal, 1]], 
  -1/2*(gc2^2*gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MH"]]]*FAPropagatorDenominator[0, 
     FCGV["MH"]]*FAPropagatorDenominator[FourMomentum[Outgoing, 2], 
     FCGV["MH"]]*FAScalarProduct[-FourMomentum[Outgoing, 1], 
     -FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 2, 
   Number == 20], Integral[FourMomentum[Internal, 1]], 
  -1/2*(gc3^3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MH"]]]*FAPropagatorDenominator[0, 
     Mchi*Sqrt[FAGaugeXi[S[100]]]]*FAPropagatorDenominator[
     FourMomentum[Outgoing, 2], FCGV["MH"]]*FAScalarProduct[
     -FourMomentum[Internal, 1], FourMomentum[Internal, 1]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    FAScalarProduct[-FourMomentum[Outgoing, 2], FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 3, Particles == 1, 
   Number == 21], Integral[FourMomentum[Internal, 1]], 
  (gc2*gc3*(cw^2 + sw^2)^2*vev*FAMetricTensor[Index[Lorentz, 1], 
     Index[Lorentz, 2]]*(-Infinity*FAFeynAmpDenominator[
       FAPropagatorDenominator[FourMomentum[Internal, 1], FCGV["MZ"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1], 
        Infinity*FCGV["MZ"]]]*FAFourVector[-FourMomentum[Internal, 1], 
       Index[Lorentz, 1]]*FAFourVector[FourMomentum[Internal, 1], 
       Index[Lorentz, 2]]*FAPropagatorDenominator[0, FCGV["MH"]]*
      FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]] + 
     FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
        FCGV["MZ"]]]*FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
      FAPropagatorDenominator[0, FCGV["MH"]]*FAPropagatorDenominator[
       FourMomentum[Outgoing, 2], FCGV["MH"]])*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    FCGV["EL"]^2)/(4*cw^2*sw^2)], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 3, Particles == 2, 
   Number == 22], Integral[FourMomentum[Internal, 1]], 
  (gc2*gc3*vev*FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
    (-Infinity*FAFeynAmpDenominator[FAPropagatorDenominator[
        FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1], Infinity*FCGV["MW"]]]*
      FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
      FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
      FAPropagatorDenominator[0, FCGV["MH"]]*FAPropagatorDenominator[
       FourMomentum[Outgoing, 2], FCGV["MH"]] + 
     FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
        FCGV["MW"]]]*FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
      FAPropagatorDenominator[0, FCGV["MH"]]*FAPropagatorDenominator[
       FourMomentum[Outgoing, 2], FCGV["MH"]])*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    FCGV["EL"]^2)/(2*sw^2)], FAFeynAmp[GraphID[Topology == 1, Generic == 1, 
   Particles == 1, Number == 23], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], Me], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], Me]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[Me + FADiracSlash[
        -FourMomentum[Internal, 1]]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[1, 1] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc8R[1, 1], 
     FANonCommutative[Me + FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 2]]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[1, 1] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc8R[1, 1]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 2, 
   Number == 24], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], Me], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], MMU]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[Me + FADiracSlash[
        -FourMomentum[Internal, 1]]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[1, 2] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc8R[1, 2], 
     FANonCommutative[MMU + FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 2]]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[2, 1] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc8R[2, 1]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 3, 
   Number == 25], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], MMU], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], Me]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[MMU + FADiracSlash[
        -FourMomentum[Internal, 1]]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[2, 1] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc8R[2, 1], 
     FANonCommutative[Me + FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 2]]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[1, 2] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc8R[1, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 4, 
   Number == 26], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], MMU], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], MMU]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[MMU + FADiracSlash[
        -FourMomentum[Internal, 1]]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[2, 2] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc8R[2, 2], 
     FANonCommutative[MMU + FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 2]]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[2, 2] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc8R[2, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 5, 
   Number == 27], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], Me], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], MTA]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[Me + FADiracSlash[
        -FourMomentum[Internal, 1]]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[1, 3] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc8R[1, 3], 
     FANonCommutative[MTA + FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 2]]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[3, 1] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc8R[3, 1]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 6, 
   Number == 28], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], MTA], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], Me]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[MTA + FADiracSlash[
        -FourMomentum[Internal, 1]]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[3, 1] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc8R[3, 1], 
     FANonCommutative[Me + FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 2]]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[1, 3] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc8R[1, 3]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 7, 
   Number == 29], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], MMU], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], MTA]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[MMU + FADiracSlash[
        -FourMomentum[Internal, 1]]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[2, 3] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc8R[2, 3], 
     FANonCommutative[MTA + FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 2]]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[3, 2] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc8R[3, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 8, 
   Number == 30], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], MTA], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], MMU]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[MTA + FADiracSlash[
        -FourMomentum[Internal, 1]]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[3, 2] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc8R[3, 2], 
     FANonCommutative[MMU + FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 2]]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[2, 3] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc8R[2, 3]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 9, 
   Number == 31], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], MTA], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], MTA]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[MTA + FADiracSlash[
        -FourMomentum[Internal, 1]]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[3, 3] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc8R[3, 3], 
     FANonCommutative[MTA + FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 2]]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[3, 3] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc8R[3, 3]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 10, 
   Number == 32], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MU"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], FCGV["MU"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MU"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[1, 1] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc9R[1, 1], 
     FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 2]] + FCGV["MU"]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[1, 1] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc9R[1, 1]]*
    SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 11, 
   Number == 33], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MU"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], FCGV["MC"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MU"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[1, 2] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc9R[1, 2], 
     FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 2]] + FCGV["MC"]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[2, 1] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc9R[2, 1]]*
    SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 12, 
   Number == 34], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MC"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], FCGV["MU"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MC"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[2, 1] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc9R[2, 1], 
     FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 2]] + FCGV["MU"]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[1, 2] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc9R[1, 2]]*
    SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 13, 
   Number == 35], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MC"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], FCGV["MC"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MC"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[2, 2] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc9R[2, 2], 
     FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 2]] + FCGV["MC"]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[2, 2] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc9R[2, 2]]*
    SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 14, 
   Number == 36], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MU"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], FCGV["MT"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MU"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[1, 3] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc9R[1, 3], 
     FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 2]] + FCGV["MT"]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[3, 1] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc9R[3, 1]]*
    SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 15, 
   Number == 37], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MT"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], FCGV["MU"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MT"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[3, 1] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc9R[3, 1], 
     FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 2]] + FCGV["MU"]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[1, 3] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc9R[1, 3]]*
    SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 16, 
   Number == 38], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MC"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], FCGV["MT"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MC"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[2, 3] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc9R[2, 3], 
     FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 2]] + FCGV["MT"]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[3, 2] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc9R[3, 2]]*
    SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 17, 
   Number == 39], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MT"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], FCGV["MC"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MT"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[3, 2] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc9R[3, 2], 
     FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 2]] + FCGV["MC"]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[2, 3] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc9R[2, 3]]*
    SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 18, 
   Number == 40], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MT"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], FCGV["MT"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MT"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[3, 3] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc9R[3, 3], 
     FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 2]] + FCGV["MT"]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[3, 3] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc9R[3, 3]]*
    SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 19, 
   Number == 41], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MD"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], FCGV["MD"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MD"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[1, 1] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc7R[1, 1], 
     FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 2]] + FCGV["MD"]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[1, 1] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc7R[1, 1]]*
    SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 20, 
   Number == 42], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MD"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], FCGV["MS"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MD"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[1, 2] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc7R[1, 2], 
     FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 2]] + FCGV["MS"]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[2, 1] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc7R[2, 1]]*
    SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 21, 
   Number == 43], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MS"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], FCGV["MD"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MS"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[2, 1] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc7R[2, 1], 
     FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 2]] + FCGV["MD"]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[1, 2] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc7R[1, 2]]*
    SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 22, 
   Number == 44], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MS"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], FCGV["MS"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MS"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[2, 2] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc7R[2, 2], 
     FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 2]] + FCGV["MS"]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[2, 2] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc7R[2, 2]]*
    SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 23, 
   Number == 45], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MD"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], FCGV["MB"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MD"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[1, 3] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc7R[1, 3], 
     FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 2]] + FCGV["MB"]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[3, 1] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc7R[3, 1]]*
    SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 24, 
   Number == 46], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MB"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], FCGV["MD"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MB"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[3, 1] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc7R[3, 1], 
     FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 2]] + FCGV["MD"]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[1, 3] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc7R[1, 3]]*
    SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 25, 
   Number == 47], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MS"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], FCGV["MB"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MS"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[2, 3] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc7R[2, 3], 
     FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 2]] + FCGV["MB"]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[3, 2] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc7R[3, 2]]*
    SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 26, 
   Number == 48], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MB"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], FCGV["MS"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MB"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[3, 2] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc7R[3, 2], 
     FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 2]] + FCGV["MS"]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[2, 3] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc7R[2, 3]]*
    SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 27, 
   Number == 49], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MB"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], FCGV["MB"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MB"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[3, 3] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc7R[3, 3], 
     FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 2]] + FCGV["MB"]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[3, 3] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc7R[3, 3]]*
    SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 1, 
   Number == 50], Integral[FourMomentum[Internal, 1]], 
  -1/2*(gc2^2*gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MH"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], FCGV["MH"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], 
     -FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 2, 
   Number == 51], Integral[FourMomentum[Internal, 1]], 
  -(gc3^3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MH"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], 
      Mchi*Sqrt[FAGaugeXi[S[100]]]]]*FAPropagatorDenominator[
     FourMomentum[Outgoing, 2], FCGV["MH"]]*FAScalarProduct[
     -FourMomentum[Internal, 1], -FourMomentum[Outgoing, 2]]*
    FAScalarProduct[FourMomentum[Internal, 1], FourMomentum[Outgoing, 2]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], 
     -FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 3, Particles == 1, 
   Number == 52], Integral[FourMomentum[Internal, 1]], 
  -1/8*(gc3*(cw^2 + sw^2)^4*vev^2*FAMetricTensor[Index[Lorentz, 1], 
      Index[Lorentz, 3]]*FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 4]]*
     (Infinity*FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Infinity*FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 2], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], 
         Infinity*FCGV["MZ"]]]*FAFourVector[-FourMomentum[Internal, 1], 
        Index[Lorentz, 1]]*FAFourVector[FourMomentum[Internal, 1], 
        Index[Lorentz, 2]]*FAFourVector[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 2], Index[Lorentz, 4]]*
       FAFourVector[FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 3]]*FAPropagatorDenominator[FourMomentum[Outgoing, 2], 
        FCGV["MH"]] + -Infinity*FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 2], Infinity*FCGV["MZ"]]]*
       FAFourVector[-FourMomentum[Internal, 1] - FourMomentum[Outgoing, 2], 
        Index[Lorentz, 4]]*FAFourVector[FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 2], Index[Lorentz, 3]]*
       FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
       FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]] + 
      -Infinity*FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Infinity*FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 2], FCGV["MZ"]]]*
       FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]]*
       FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MZ"]], FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 2], FCGV["MZ"]]]*FAMetricTensor[
        Index[Lorentz, 1], Index[Lorentz, 2]]*FAMetricTensor[
        Index[Lorentz, 3], Index[Lorentz, 4]]*FAPropagatorDenominator[
        FourMomentum[Outgoing, 2], FCGV["MH"]])*FAScalarProduct[
      -FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*FCGV["EL"]^4)/
    (cw^4*sw^4)], FAFeynAmp[GraphID[Topology == 1, Generic == 3, 
   Particles == 2, Number == 53], Integral[FourMomentum[Internal, 1]], 
  -1/4*(gc3*vev^2*FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
     FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 4]]*
     (Infinity*FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Infinity*FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 2], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], 
         Infinity*FCGV["MW"]]]*FAFourVector[-FourMomentum[Internal, 1], 
        Index[Lorentz, 1]]*FAFourVector[FourMomentum[Internal, 1], 
        Index[Lorentz, 2]]*FAFourVector[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 2], Index[Lorentz, 4]]*
       FAFourVector[FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], 
        Index[Lorentz, 3]]*FAPropagatorDenominator[FourMomentum[Outgoing, 2], 
        FCGV["MH"]] + -Infinity*FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] + FourMomentum[Outgoing, 2], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 2], Infinity*FCGV["MW"]]]*
       FAFourVector[-FourMomentum[Internal, 1] - FourMomentum[Outgoing, 2], 
        Index[Lorentz, 4]]*FAFourVector[FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 2], Index[Lorentz, 3]]*
       FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
       FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]] + 
      -Infinity*FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Infinity*FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 2], FCGV["MW"]]]*
       FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]]*
       FAPropagatorDenominator[FourMomentum[Outgoing, 2], FCGV["MH"]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 2], FCGV["MW"]]]*FAMetricTensor[
        Index[Lorentz, 1], Index[Lorentz, 2]]*FAMetricTensor[
        Index[Lorentz, 3], Index[Lorentz, 4]]*FAPropagatorDenominator[
        FourMomentum[Outgoing, 2], FCGV["MH"]])*FAScalarProduct[
      -FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*FCGV["EL"]^4)/
    sw^4], FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 1, 
   Number == 54], Integral[FourMomentum[Internal, 1]], 
  (-I)*gc2*gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], Me]]*FAPropagatorDenominator[0, FCGV["MH"]]*
   FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]]*
   FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
   MatrixTrace[FANonCommutative[Me + FADiracSlash[
       -FourMomentum[Internal, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[1, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc8R[1, 1]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 2, 
   Number == 55], Integral[FourMomentum[Internal, 1]], 
  (-I)*gc2*gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], MMU]]*FAPropagatorDenominator[0, FCGV["MH"]]*
   FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]]*
   FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
   MatrixTrace[FANonCommutative[MMU + FADiracSlash[
       -FourMomentum[Internal, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[2, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc8R[2, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 3, 
   Number == 56], Integral[FourMomentum[Internal, 1]], 
  (-I)*gc2*gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], MTA]]*FAPropagatorDenominator[0, FCGV["MH"]]*
   FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]]*
   FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
   MatrixTrace[FANonCommutative[MTA + FADiracSlash[
       -FourMomentum[Internal, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[3, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc8R[3, 3]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 4, 
   Number == 57], Integral[FourMomentum[Internal, 1]], 
  (-I)*gc2*gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MU"]]]*FAPropagatorDenominator[0, 
    FCGV["MH"]]*FAPropagatorDenominator[FourMomentum[Outgoing, 1], 
    FCGV["MH"]]*FAScalarProduct[-FourMomentum[Outgoing, 1], 
    -FourMomentum[Outgoing, 2]]*MatrixTrace[FANonCommutative[
     FADiracSlash[-FourMomentum[Internal, 1]] + FCGV["MU"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[1, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc9R[1, 1]]*
   SumOver[Index[Colour, 4], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 5, 
   Number == 58], Integral[FourMomentum[Internal, 1]], 
  (-I)*gc2*gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MC"]]]*FAPropagatorDenominator[0, 
    FCGV["MH"]]*FAPropagatorDenominator[FourMomentum[Outgoing, 1], 
    FCGV["MH"]]*FAScalarProduct[-FourMomentum[Outgoing, 1], 
    -FourMomentum[Outgoing, 2]]*MatrixTrace[FANonCommutative[
     FADiracSlash[-FourMomentum[Internal, 1]] + FCGV["MC"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[2, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc9R[2, 2]]*
   SumOver[Index[Colour, 4], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 6, 
   Number == 59], Integral[FourMomentum[Internal, 1]], 
  (-I)*gc2*gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MT"]]]*FAPropagatorDenominator[0, 
    FCGV["MH"]]*FAPropagatorDenominator[FourMomentum[Outgoing, 1], 
    FCGV["MH"]]*FAScalarProduct[-FourMomentum[Outgoing, 1], 
    -FourMomentum[Outgoing, 2]]*MatrixTrace[FANonCommutative[
     FADiracSlash[-FourMomentum[Internal, 1]] + FCGV["MT"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[3, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc9R[3, 3]]*
   SumOver[Index[Colour, 4], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 7, 
   Number == 60], Integral[FourMomentum[Internal, 1]], 
  (-I)*gc2*gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MD"]]]*FAPropagatorDenominator[0, 
    FCGV["MH"]]*FAPropagatorDenominator[FourMomentum[Outgoing, 1], 
    FCGV["MH"]]*FAScalarProduct[-FourMomentum[Outgoing, 1], 
    -FourMomentum[Outgoing, 2]]*MatrixTrace[FANonCommutative[
     FADiracSlash[-FourMomentum[Internal, 1]] + FCGV["MD"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[1, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc7R[1, 1]]*
   SumOver[Index[Colour, 4], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 8, 
   Number == 61], Integral[FourMomentum[Internal, 1]], 
  (-I)*gc2*gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MS"]]]*FAPropagatorDenominator[0, 
    FCGV["MH"]]*FAPropagatorDenominator[FourMomentum[Outgoing, 1], 
    FCGV["MH"]]*FAScalarProduct[-FourMomentum[Outgoing, 1], 
    -FourMomentum[Outgoing, 2]]*MatrixTrace[FANonCommutative[
     FADiracSlash[-FourMomentum[Internal, 1]] + FCGV["MS"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[2, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc7R[2, 2]]*
   SumOver[Index[Colour, 4], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 9, 
   Number == 62], Integral[FourMomentum[Internal, 1]], 
  (-I)*gc2*gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MB"]]]*FAPropagatorDenominator[0, 
    FCGV["MH"]]*FAPropagatorDenominator[FourMomentum[Outgoing, 1], 
    FCGV["MH"]]*FAScalarProduct[-FourMomentum[Outgoing, 1], 
    -FourMomentum[Outgoing, 2]]*MatrixTrace[FANonCommutative[
     FADiracSlash[-FourMomentum[Internal, 1]] + FCGV["MB"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[3, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc7R[3, 3]]*
   SumOver[Index[Colour, 4], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 1, 
   Number == 63], Integral[FourMomentum[Internal, 1]], 
  -1/2*(gc2^2*gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MH"]]]*FAPropagatorDenominator[0, 
     FCGV["MH"]]*FAPropagatorDenominator[FourMomentum[Outgoing, 1], 
     FCGV["MH"]]*FAScalarProduct[-FourMomentum[Outgoing, 1], 
     -FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 2, 
   Number == 64], Integral[FourMomentum[Internal, 1]], 
  -1/2*(gc3^3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MH"]]]*FAPropagatorDenominator[0, 
     Mchi*Sqrt[FAGaugeXi[S[100]]]]*FAPropagatorDenominator[
     FourMomentum[Outgoing, 1], FCGV["MH"]]*FAScalarProduct[
     -FourMomentum[Internal, 1], FourMomentum[Internal, 1]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], FourMomentum[Outgoing, 1]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], 
     -FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 3, Particles == 1, 
   Number == 65], Integral[FourMomentum[Internal, 1]], 
  (gc2*gc3*(cw^2 + sw^2)^2*vev*FAMetricTensor[Index[Lorentz, 1], 
     Index[Lorentz, 2]]*(-Infinity*FAFeynAmpDenominator[
       FAPropagatorDenominator[FourMomentum[Internal, 1], FCGV["MZ"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1], 
        Infinity*FCGV["MZ"]]]*FAFourVector[-FourMomentum[Internal, 1], 
       Index[Lorentz, 1]]*FAFourVector[FourMomentum[Internal, 1], 
       Index[Lorentz, 2]]*FAPropagatorDenominator[0, FCGV["MH"]]*
      FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]] + 
     FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
        FCGV["MZ"]]]*FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
      FAPropagatorDenominator[0, FCGV["MH"]]*FAPropagatorDenominator[
       FourMomentum[Outgoing, 1], FCGV["MH"]])*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    FCGV["EL"]^2)/(4*cw^2*sw^2)], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 3, Particles == 2, 
   Number == 66], Integral[FourMomentum[Internal, 1]], 
  (gc2*gc3*vev*FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
    (-Infinity*FAFeynAmpDenominator[FAPropagatorDenominator[
        FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1], Infinity*FCGV["MW"]]]*
      FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
      FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
      FAPropagatorDenominator[0, FCGV["MH"]]*FAPropagatorDenominator[
       FourMomentum[Outgoing, 1], FCGV["MH"]] + 
     FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
        FCGV["MW"]]]*FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
      FAPropagatorDenominator[0, FCGV["MH"]]*FAPropagatorDenominator[
       FourMomentum[Outgoing, 1], FCGV["MH"]])*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    FCGV["EL"]^2)/(2*sw^2)], FAFeynAmp[GraphID[Topology == 1, Generic == 1, 
   Particles == 1, Number == 67], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], Me], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], Me]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[Me + FADiracSlash[
        -FourMomentum[Internal, 1]]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[1, 1] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc8R[1, 1], 
     FANonCommutative[Me + FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1]]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[1, 1] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc8R[1, 1]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 2, 
   Number == 68], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], Me], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], MMU]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[Me + FADiracSlash[
        -FourMomentum[Internal, 1]]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[1, 2] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc8R[1, 2], 
     FANonCommutative[MMU + FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1]]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[2, 1] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc8R[2, 1]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 3, 
   Number == 69], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], MMU], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], Me]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[MMU + FADiracSlash[
        -FourMomentum[Internal, 1]]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[2, 1] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc8R[2, 1], 
     FANonCommutative[Me + FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1]]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[1, 2] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc8R[1, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 4, 
   Number == 70], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], MMU], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], MMU]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[MMU + FADiracSlash[
        -FourMomentum[Internal, 1]]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[2, 2] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc8R[2, 2], 
     FANonCommutative[MMU + FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1]]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[2, 2] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc8R[2, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 5, 
   Number == 71], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], Me], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], MTA]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[Me + FADiracSlash[
        -FourMomentum[Internal, 1]]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[1, 3] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc8R[1, 3], 
     FANonCommutative[MTA + FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1]]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[3, 1] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc8R[3, 1]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 6, 
   Number == 72], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], MTA], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], Me]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[MTA + FADiracSlash[
        -FourMomentum[Internal, 1]]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[3, 1] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc8R[3, 1], 
     FANonCommutative[Me + FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1]]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[1, 3] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc8R[1, 3]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 7, 
   Number == 73], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], MMU], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], MTA]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[MMU + FADiracSlash[
        -FourMomentum[Internal, 1]]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[2, 3] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc8R[2, 3], 
     FANonCommutative[MTA + FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1]]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[3, 2] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc8R[3, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 8, 
   Number == 74], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], MTA], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], MMU]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[MTA + FADiracSlash[
        -FourMomentum[Internal, 1]]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[3, 2] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc8R[3, 2], 
     FANonCommutative[MMU + FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1]]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[2, 3] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc8R[2, 3]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 9, 
   Number == 75], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], MTA], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], MTA]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[MTA + FADiracSlash[
        -FourMomentum[Internal, 1]]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[3, 3] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc8R[3, 3], 
     FANonCommutative[MTA + FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1]]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[3, 3] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc8R[3, 3]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 10, 
   Number == 76], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MU"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], FCGV["MU"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MU"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[1, 1] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc9R[1, 1], 
     FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1]] + FCGV["MU"]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[1, 1] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc9R[1, 1]]*
    SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 11, 
   Number == 77], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MU"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], FCGV["MC"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MU"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[1, 2] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc9R[1, 2], 
     FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1]] + FCGV["MC"]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[2, 1] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc9R[2, 1]]*
    SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 12, 
   Number == 78], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MC"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], FCGV["MU"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MC"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[2, 1] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc9R[2, 1], 
     FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1]] + FCGV["MU"]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[1, 2] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc9R[1, 2]]*
    SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 13, 
   Number == 79], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MC"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], FCGV["MC"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MC"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[2, 2] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc9R[2, 2], 
     FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1]] + FCGV["MC"]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[2, 2] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc9R[2, 2]]*
    SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 14, 
   Number == 80], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MU"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], FCGV["MT"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MU"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[1, 3] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc9R[1, 3], 
     FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1]] + FCGV["MT"]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[3, 1] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc9R[3, 1]]*
    SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 15, 
   Number == 81], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MT"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], FCGV["MU"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MT"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[3, 1] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc9R[3, 1], 
     FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1]] + FCGV["MU"]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[1, 3] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc9R[1, 3]]*
    SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 16, 
   Number == 82], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MC"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], FCGV["MT"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MC"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[2, 3] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc9R[2, 3], 
     FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1]] + FCGV["MT"]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[3, 2] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc9R[3, 2]]*
    SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 17, 
   Number == 83], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MT"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], FCGV["MC"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MT"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[3, 2] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc9R[3, 2], 
     FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1]] + FCGV["MC"]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[2, 3] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc9R[2, 3]]*
    SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 18, 
   Number == 84], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MT"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], FCGV["MT"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MT"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[3, 3] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc9R[3, 3], 
     FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1]] + FCGV["MT"]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[3, 3] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc9R[3, 3]]*
    SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 19, 
   Number == 85], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MD"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], FCGV["MD"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MD"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[1, 1] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc7R[1, 1], 
     FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1]] + FCGV["MD"]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[1, 1] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc7R[1, 1]]*
    SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 20, 
   Number == 86], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MD"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], FCGV["MS"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MD"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[1, 2] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc7R[1, 2], 
     FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1]] + FCGV["MS"]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[2, 1] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc7R[2, 1]]*
    SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 21, 
   Number == 87], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MS"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], FCGV["MD"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MS"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[2, 1] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc7R[2, 1], 
     FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1]] + FCGV["MD"]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[1, 2] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc7R[1, 2]]*
    SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 22, 
   Number == 88], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MS"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], FCGV["MS"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MS"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[2, 2] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc7R[2, 2], 
     FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1]] + FCGV["MS"]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[2, 2] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc7R[2, 2]]*
    SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 23, 
   Number == 89], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MD"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], FCGV["MB"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MD"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[1, 3] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc7R[1, 3], 
     FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1]] + FCGV["MB"]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[3, 1] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc7R[3, 1]]*
    SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 24, 
   Number == 90], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MB"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], FCGV["MD"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MB"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[3, 1] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc7R[3, 1], 
     FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1]] + FCGV["MD"]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[1, 3] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc7R[1, 3]]*
    SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 25, 
   Number == 91], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MS"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], FCGV["MB"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MS"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[2, 3] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc7R[2, 3], 
     FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1]] + FCGV["MB"]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[3, 2] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc7R[3, 2]]*
    SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 26, 
   Number == 92], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MB"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], FCGV["MS"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MB"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[3, 2] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc7R[3, 2], 
     FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1]] + FCGV["MS"]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[2, 3] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc7R[2, 3]]*
    SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 27, 
   Number == 93], Integral[FourMomentum[Internal, 1]], 
  -(gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MB"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], FCGV["MB"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*
    MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
       FCGV["MB"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[3, 3] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc7R[3, 3], 
     FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1]] + FCGV["MB"]], 
     I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[3, 3] + 
      I*FANonCommutative[FAChiralityProjector[1]]*gc7R[3, 3]]*
    SumOver[Index[Colour, 4], 3])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 1, 
   Number == 94], Integral[FourMomentum[Internal, 1]], 
  -1/2*(gc2^2*gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MH"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], FCGV["MH"]]]*
    FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], 
     -FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 2, 
   Number == 95], Integral[FourMomentum[Internal, 1]], 
  -(gc3^3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MH"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
      Mchi*Sqrt[FAGaugeXi[S[100]]]]]*FAPropagatorDenominator[
     FourMomentum[Outgoing, 1], FCGV["MH"]]*FAScalarProduct[
     -FourMomentum[Internal, 1], -FourMomentum[Outgoing, 1]]*
    FAScalarProduct[FourMomentum[Internal, 1], FourMomentum[Outgoing, 1]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], 
     -FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 3, Particles == 1, 
   Number == 96], Integral[FourMomentum[Internal, 1]], 
  -1/8*(gc3*(cw^2 + sw^2)^4*vev^2*FAMetricTensor[Index[Lorentz, 1], 
      Index[Lorentz, 3]]*FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 4]]*
     (Infinity*FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Infinity*FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 1], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
         Infinity*FCGV["MZ"]]]*FAFourVector[-FourMomentum[Internal, 1], 
        Index[Lorentz, 1]]*FAFourVector[FourMomentum[Internal, 1], 
        Index[Lorentz, 2]]*FAFourVector[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], Index[Lorentz, 4]]*
       FAFourVector[FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
        Index[Lorentz, 3]]*FAPropagatorDenominator[FourMomentum[Outgoing, 1], 
        FCGV["MH"]] + -Infinity*FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 1], Infinity*FCGV["MZ"]]]*
       FAFourVector[-FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
        Index[Lorentz, 4]]*FAFourVector[FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1], Index[Lorentz, 3]]*
       FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
       FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]] + 
      -Infinity*FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Infinity*FCGV["MZ"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 1], FCGV["MZ"]]]*
       FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]]*
       FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MZ"]], FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 1], FCGV["MZ"]]]*FAMetricTensor[
        Index[Lorentz, 1], Index[Lorentz, 2]]*FAMetricTensor[
        Index[Lorentz, 3], Index[Lorentz, 4]]*FAPropagatorDenominator[
        FourMomentum[Outgoing, 1], FCGV["MH"]])*FAScalarProduct[
      -FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*FCGV["EL"]^4)/
    (cw^4*sw^4)], FAFeynAmp[GraphID[Topology == 1, Generic == 3, 
   Particles == 2, Number == 97], Integral[FourMomentum[Internal, 1]], 
  -1/4*(gc3*vev^2*FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
     FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 4]]*
     (Infinity*FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Infinity*FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
         Infinity*FCGV["MW"]]]*FAFourVector[-FourMomentum[Internal, 1], 
        Index[Lorentz, 1]]*FAFourVector[FourMomentum[Internal, 1], 
        Index[Lorentz, 2]]*FAFourVector[-FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], Index[Lorentz, 4]]*
       FAFourVector[FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
        Index[Lorentz, 3]]*FAPropagatorDenominator[FourMomentum[Outgoing, 1], 
        FCGV["MH"]] + -Infinity*FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 1], Infinity*FCGV["MW"]]]*
       FAFourVector[-FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
        Index[Lorentz, 4]]*FAFourVector[FourMomentum[Internal, 1] + 
         FourMomentum[Outgoing, 1], Index[Lorentz, 3]]*
       FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
       FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]] + 
      -Infinity*FAFeynAmpDenominator[FAPropagatorDenominator[
         FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
         FourMomentum[Internal, 1], Infinity*FCGV["MW"]], 
        FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 1], FCGV["MW"]]]*
       FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
       FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
       FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]]*
       FAPropagatorDenominator[FourMomentum[Outgoing, 1], FCGV["MH"]] + 
      FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
         FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1] + 
          FourMomentum[Outgoing, 1], FCGV["MW"]]]*FAMetricTensor[
        Index[Lorentz, 1], Index[Lorentz, 2]]*FAMetricTensor[
        Index[Lorentz, 3], Index[Lorentz, 4]]*FAPropagatorDenominator[
        FourMomentum[Outgoing, 1], FCGV["MH"]])*FAScalarProduct[
      -FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]]*FCGV["EL"]^4)/
    sw^4], FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 1, 
   Number == 98], Integral[FourMomentum[Internal, 1]], 
  (-I)*gc2*gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], Me]]*FAPropagatorDenominator[0, FCGV["MH"]]*
   FAPropagatorDenominator[FourMomentum[Outgoing, 1] + 
     FourMomentum[Outgoing, 2], FCGV["MH"]]*FAScalarProduct[0, 
    -FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]]*
   MatrixTrace[FANonCommutative[Me + FADiracSlash[
       -FourMomentum[Internal, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[1, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc8R[1, 1]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 2, 
   Number == 99], Integral[FourMomentum[Internal, 1]], 
  (-I)*gc2*gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], MMU]]*FAPropagatorDenominator[0, FCGV["MH"]]*
   FAPropagatorDenominator[FourMomentum[Outgoing, 1] + 
     FourMomentum[Outgoing, 2], FCGV["MH"]]*FAScalarProduct[0, 
    -FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]]*
   MatrixTrace[FANonCommutative[MMU + FADiracSlash[
       -FourMomentum[Internal, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[2, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc8R[2, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 3, 
   Number == 100], Integral[FourMomentum[Internal, 1]], 
  (-I)*gc2*gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], MTA]]*FAPropagatorDenominator[0, FCGV["MH"]]*
   FAPropagatorDenominator[FourMomentum[Outgoing, 1] + 
     FourMomentum[Outgoing, 2], FCGV["MH"]]*FAScalarProduct[0, 
    -FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]]*
   MatrixTrace[FANonCommutative[MTA + FADiracSlash[
       -FourMomentum[Internal, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[3, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc8R[3, 3]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 4, 
   Number == 101], Integral[FourMomentum[Internal, 1]], 
  (-I)*gc2*gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MU"]]]*FAPropagatorDenominator[0, 
    FCGV["MH"]]*FAPropagatorDenominator[FourMomentum[Outgoing, 1] + 
     FourMomentum[Outgoing, 2], FCGV["MH"]]*FAScalarProduct[0, 
    -FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MU"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[1, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc9R[1, 1]]*
   SumOver[Index[Colour, 4], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 5, 
   Number == 102], Integral[FourMomentum[Internal, 1]], 
  (-I)*gc2*gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MC"]]]*FAPropagatorDenominator[0, 
    FCGV["MH"]]*FAPropagatorDenominator[FourMomentum[Outgoing, 1] + 
     FourMomentum[Outgoing, 2], FCGV["MH"]]*FAScalarProduct[0, 
    -FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MC"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[2, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc9R[2, 2]]*
   SumOver[Index[Colour, 4], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 6, 
   Number == 103], Integral[FourMomentum[Internal, 1]], 
  (-I)*gc2*gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MT"]]]*FAPropagatorDenominator[0, 
    FCGV["MH"]]*FAPropagatorDenominator[FourMomentum[Outgoing, 1] + 
     FourMomentum[Outgoing, 2], FCGV["MH"]]*FAScalarProduct[0, 
    -FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MT"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[3, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc9R[3, 3]]*
   SumOver[Index[Colour, 4], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 7, 
   Number == 104], Integral[FourMomentum[Internal, 1]], 
  (-I)*gc2*gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MD"]]]*FAPropagatorDenominator[0, 
    FCGV["MH"]]*FAPropagatorDenominator[FourMomentum[Outgoing, 1] + 
     FourMomentum[Outgoing, 2], FCGV["MH"]]*FAScalarProduct[0, 
    -FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MD"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[1, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc7R[1, 1]]*
   SumOver[Index[Colour, 4], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 8, 
   Number == 105], Integral[FourMomentum[Internal, 1]], 
  (-I)*gc2*gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MS"]]]*FAPropagatorDenominator[0, 
    FCGV["MH"]]*FAPropagatorDenominator[FourMomentum[Outgoing, 1] + 
     FourMomentum[Outgoing, 2], FCGV["MH"]]*FAScalarProduct[0, 
    -FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MS"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[2, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc7R[2, 2]]*
   SumOver[Index[Colour, 4], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 9, 
   Number == 106], Integral[FourMomentum[Internal, 1]], 
  (-I)*gc2*gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MB"]]]*FAPropagatorDenominator[0, 
    FCGV["MH"]]*FAPropagatorDenominator[FourMomentum[Outgoing, 1] + 
     FourMomentum[Outgoing, 2], FCGV["MH"]]*FAScalarProduct[0, 
    -FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MB"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[3, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc7R[3, 3]]*
   SumOver[Index[Colour, 4], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 1, 
   Number == 107], Integral[FourMomentum[Internal, 1]], 
  -1/2*(gc2^2*gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MH"]]]*FAPropagatorDenominator[0, 
     FCGV["MH"]]*FAPropagatorDenominator[FourMomentum[Outgoing, 1] + 
      FourMomentum[Outgoing, 2], FCGV["MH"]]*FAScalarProduct[0, 
     -FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 3, Particles == 1, 
   Number == 108], Integral[FourMomentum[Internal, 1]], 
  (gc2*gc3*(cw^2 + sw^2)^2*vev*FAMetricTensor[Index[Lorentz, 1], 
     Index[Lorentz, 2]]*(-Infinity*FAFeynAmpDenominator[
       FAPropagatorDenominator[FourMomentum[Internal, 1], FCGV["MZ"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1], 
        Infinity*FCGV["MZ"]]]*FAFourVector[-FourMomentum[Internal, 1], 
       Index[Lorentz, 1]]*FAFourVector[FourMomentum[Internal, 1], 
       Index[Lorentz, 2]]*FAPropagatorDenominator[0, FCGV["MH"]]*
      FAPropagatorDenominator[FourMomentum[Outgoing, 1] + 
        FourMomentum[Outgoing, 2], FCGV["MH"]] + 
     FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
        FCGV["MZ"]]]*FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
      FAPropagatorDenominator[0, FCGV["MH"]]*FAPropagatorDenominator[
       FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], FCGV["MH"]])*
    FAScalarProduct[0, -FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 
       2]]*FCGV["EL"]^2)/(4*cw^2*sw^2)], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 3, Particles == 2, 
   Number == 109], Integral[FourMomentum[Internal, 1]], 
  (gc2*gc3*vev*FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
    (-Infinity*FAFeynAmpDenominator[FAPropagatorDenominator[
        FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1], Infinity*FCGV["MW"]]]*
      FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
      FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
      FAPropagatorDenominator[0, FCGV["MH"]]*FAPropagatorDenominator[
       FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], FCGV["MH"]] + 
     FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
        FCGV["MW"]]]*FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
      FAPropagatorDenominator[0, FCGV["MH"]]*FAPropagatorDenominator[
       FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2], FCGV["MH"]])*
    FAScalarProduct[0, -FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 
       2]]*FCGV["EL"]^2)/(2*sw^2)], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 1, 
   Number == 110], Integral[FourMomentum[Internal, 1]], 
  -1/2*(gc2^2*gc3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MH"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
       FourMomentum[Outgoing, 2], FCGV["MH"]]]*FAPropagatorDenominator[
     -FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], FCGV["MH"]]*
    FAScalarProduct[-FourMomentum[Internal, 1], FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]])], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 2, 
   Number == 111], Integral[FourMomentum[Internal, 1]], 
  -1/2*(gc3^3*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MH"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1] - 
       FourMomentum[Outgoing, 2], FCGV["MH"]]]*FAPropagatorDenominator[
     -FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2], 
     Mchi*Sqrt[FAGaugeXi[S[100]]]]*FAScalarProduct[
     -FourMomentum[Internal, 1], FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1] - FourMomentum[Outgoing, 2]]*
    FAScalarProduct[FourMomentum[Internal, 1], -FourMomentum[Internal, 1] + 
      FourMomentum[Outgoing, 1] + FourMomentum[Outgoing, 2]]*
    FAScalarProduct[-FourMomentum[Outgoing, 1], -FourMomentum[Outgoing, 2]])]]
