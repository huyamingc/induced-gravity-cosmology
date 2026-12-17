FAFeynAmpList[Process -> {{S[1], FourMomentum[Incoming, 1], FCGV["MH"], 
      {}}} -> {{S[1], FourMomentum[Outgoing, 1], FCGV["MH"], {}}}, 
  Model -> {"SMchiU_FA"}, GenericModel -> {"SMchiU_FA"}, 
  AmplitudeLevel -> {Particles}, ExcludeParticles -> {}, 
  ExcludeFieldPoints -> {}, LastSelections -> {}][
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 1, Number == 1], 
  Integral[FourMomentum[Internal, 1]], 
  3*lam*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MH"]]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 1, Number == 2], 
  Integral[FourMomentum[Internal, 1]], 
  ((cw^2 + sw^2)^2*FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
    ((1 - xiZ)*FAFeynAmpDenominator[FAPropagatorDenominator[
        FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1], Sqrt[xiZ]*FCGV["MZ"]]]*
      FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
      FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]] + 
     FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
        FCGV["MZ"]]]*FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]])*
    FCGV["EL"]^2)/(4*cw^2*sw^2)], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 2, Number == 3], 
  Integral[FourMomentum[Internal, 1]], 
  (FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
    ((1 - xiW)*FAFeynAmpDenominator[FAPropagatorDenominator[
        FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1], Sqrt[xiW]*FCGV["MW"]]]*
      FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
      FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]] + 
     FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
        FCGV["MW"]]]*FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]])*
    FCGV["EL"]^2)/(2*sw^2)], FAFeynAmp[GraphID[Topology == 1, Generic == 1, 
   Particles == 1, Number == 4], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     Me], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], Me]]*
   MatrixTrace[FANonCommutative[Me + FADiracSlash[
       -FourMomentum[Internal, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[1, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc8R[1, 1], 
    FANonCommutative[Me + FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[1, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc8R[1, 1]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 2, Number == 5], 
  Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     Me], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], MMU]]*
   MatrixTrace[FANonCommutative[Me + FADiracSlash[
       -FourMomentum[Internal, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[1, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc8R[1, 2], 
    FANonCommutative[MMU + FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[2, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc8R[2, 1]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 3, Number == 6], 
  Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     MMU], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], Me]]*
   MatrixTrace[FANonCommutative[MMU + FADiracSlash[
       -FourMomentum[Internal, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[2, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc8R[2, 1], 
    FANonCommutative[Me + FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[1, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc8R[1, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 4, Number == 7], 
  Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     MMU], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], MMU]]*
   MatrixTrace[FANonCommutative[MMU + FADiracSlash[
       -FourMomentum[Internal, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[2, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc8R[2, 2], 
    FANonCommutative[MMU + FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[2, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc8R[2, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 5, Number == 8], 
  Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     Me], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], MTA]]*
   MatrixTrace[FANonCommutative[Me + FADiracSlash[
       -FourMomentum[Internal, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[1, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc8R[1, 3], 
    FANonCommutative[MTA + FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[3, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc8R[3, 1]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 6, Number == 9], 
  Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     MTA], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], Me]]*
   MatrixTrace[FANonCommutative[MTA + FADiracSlash[
       -FourMomentum[Internal, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[3, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc8R[3, 1], 
    FANonCommutative[Me + FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[1, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc8R[1, 3]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 7, 
   Number == 10], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     MMU], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], MTA]]*
   MatrixTrace[FANonCommutative[MMU + FADiracSlash[
       -FourMomentum[Internal, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[2, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc8R[2, 3], 
    FANonCommutative[MTA + FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[3, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc8R[3, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 8, 
   Number == 11], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     MTA], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], MMU]]*
   MatrixTrace[FANonCommutative[MTA + FADiracSlash[
       -FourMomentum[Internal, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[3, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc8R[3, 2], 
    FANonCommutative[MMU + FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[2, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc8R[2, 3]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 9, 
   Number == 12], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     MTA], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], MTA]]*
   MatrixTrace[FANonCommutative[MTA + FADiracSlash[
       -FourMomentum[Internal, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[3, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc8R[3, 3], 
    FANonCommutative[MTA + FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc8L[3, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc8R[3, 3]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 10, 
   Number == 13], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MU"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MU"]]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MU"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[1, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc9R[1, 1], 
    FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]] + FCGV["MU"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[1, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc9R[1, 1]]*
   SumOver[Index[Colour, 3], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 11, 
   Number == 14], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MU"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MC"]]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MU"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[1, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc9R[1, 2], 
    FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]] + FCGV["MC"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[2, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc9R[2, 1]]*
   SumOver[Index[Colour, 3], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 12, 
   Number == 15], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MC"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MU"]]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MC"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[2, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc9R[2, 1], 
    FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]] + FCGV["MU"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[1, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc9R[1, 2]]*
   SumOver[Index[Colour, 3], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 13, 
   Number == 16], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MC"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MC"]]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MC"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[2, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc9R[2, 2], 
    FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]] + FCGV["MC"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[2, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc9R[2, 2]]*
   SumOver[Index[Colour, 3], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 14, 
   Number == 17], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MU"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MT"]]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MU"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[1, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc9R[1, 3], 
    FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]] + FCGV["MT"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[3, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc9R[3, 1]]*
   SumOver[Index[Colour, 3], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 15, 
   Number == 18], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MT"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MU"]]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MT"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[3, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc9R[3, 1], 
    FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]] + FCGV["MU"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[1, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc9R[1, 3]]*
   SumOver[Index[Colour, 3], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 16, 
   Number == 19], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MC"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MT"]]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MC"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[2, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc9R[2, 3], 
    FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]] + FCGV["MT"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[3, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc9R[3, 2]]*
   SumOver[Index[Colour, 3], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 17, 
   Number == 20], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MT"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MC"]]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MT"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[3, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc9R[3, 2], 
    FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]] + FCGV["MC"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[2, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc9R[2, 3]]*
   SumOver[Index[Colour, 3], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 18, 
   Number == 21], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MT"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MT"]]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MT"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[3, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc9R[3, 3], 
    FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]] + FCGV["MT"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc9L[3, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc9R[3, 3]]*
   SumOver[Index[Colour, 3], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 19, 
   Number == 22], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MD"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MD"]]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MD"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[1, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc7R[1, 1], 
    FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]] + FCGV["MD"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[1, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc7R[1, 1]]*
   SumOver[Index[Colour, 3], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 20, 
   Number == 23], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MD"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MS"]]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MD"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[1, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc7R[1, 2], 
    FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]] + FCGV["MS"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[2, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc7R[2, 1]]*
   SumOver[Index[Colour, 3], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 21, 
   Number == 24], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MS"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MD"]]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MS"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[2, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc7R[2, 1], 
    FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]] + FCGV["MD"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[1, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc7R[1, 2]]*
   SumOver[Index[Colour, 3], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 22, 
   Number == 25], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MS"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MS"]]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MS"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[2, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc7R[2, 2], 
    FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]] + FCGV["MS"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[2, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc7R[2, 2]]*
   SumOver[Index[Colour, 3], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 23, 
   Number == 26], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MD"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MB"]]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MD"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[1, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc7R[1, 3], 
    FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]] + FCGV["MB"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[3, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc7R[3, 1]]*
   SumOver[Index[Colour, 3], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 24, 
   Number == 27], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MB"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MD"]]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MB"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[3, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc7R[3, 1], 
    FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]] + FCGV["MD"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[1, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc7R[1, 3]]*
   SumOver[Index[Colour, 3], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 25, 
   Number == 28], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MS"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MB"]]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MS"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[2, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc7R[2, 3], 
    FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]] + FCGV["MB"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[3, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc7R[3, 2]]*
   SumOver[Index[Colour, 3], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 26, 
   Number == 29], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MB"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MS"]]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MB"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[3, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc7R[3, 2], 
    FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]] + FCGV["MS"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[2, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc7R[2, 3]]*
   SumOver[Index[Colour, 3], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 27, 
   Number == 30], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MB"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MB"]]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MB"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[3, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc7R[3, 3], 
    FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]] + FCGV["MB"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc7L[3, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc7R[3, 3]]*
   SumOver[Index[Colour, 3], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 1, 
   Number == 31], Integral[FourMomentum[Internal, 1]], 
  (gc2^2*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MH"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MH"]]])/
   2], FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 2, 
   Number == 32], Integral[FourMomentum[Internal, 1]], 
  gc3^2*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MH"]], FAPropagatorDenominator[
     FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], Mchi]]*
   FAScalarProduct[FourMomentum[Incoming, 1], -FourMomentum[Internal, 1]]*
   FAScalarProduct[FourMomentum[Internal, 1], -FourMomentum[Outgoing, 1]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 3, Particles == 1, 
   Number == 33], Integral[FourMomentum[Internal, 1]], 
  ((cw^2 + sw^2)^4*vev^2*FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
    FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 4]]*
    ((1 - xiZ)^2*FAFeynAmpDenominator[FAPropagatorDenominator[
        FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1], Sqrt[xiZ]*FCGV["MZ"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], FCGV["MZ"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
        Sqrt[xiZ]*FCGV["MZ"]]]*FAFourVector[-FourMomentum[Internal, 1], 
       Index[Lorentz, 1]]*FAFourVector[FourMomentum[Internal, 1], 
       Index[Lorentz, 2]]*FAFourVector[FourMomentum[Internal, 1] - 
        FourMomentum[Outgoing, 1], Index[Lorentz, 3]]*
      FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
       Index[Lorentz, 4]] + (1 - xiZ)*FAFeynAmpDenominator[
       FAPropagatorDenominator[FourMomentum[Internal, 1], FCGV["MZ"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], FCGV["MZ"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
        Sqrt[xiZ]*FCGV["MZ"]]]*FAFourVector[FourMomentum[Internal, 1] - 
        FourMomentum[Outgoing, 1], Index[Lorentz, 3]]*
      FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
       Index[Lorentz, 4]]*FAMetricTensor[Index[Lorentz, 1], 
       Index[Lorentz, 2]] + (1 - xiZ)*FAFeynAmpDenominator[
       FAPropagatorDenominator[FourMomentum[Internal, 1], FCGV["MZ"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1], 
        Sqrt[xiZ]*FCGV["MZ"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MZ"]]]*
      FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
      FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
      FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]] + 
     FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
        FCGV["MZ"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], FCGV["MZ"]]]*FAMetricTensor[
       Index[Lorentz, 1], Index[Lorentz, 2]]*FAMetricTensor[
       Index[Lorentz, 3], Index[Lorentz, 4]])*FCGV["EL"]^4)/(8*cw^4*sw^4)], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 3, Particles == 2, 
   Number == 34], Integral[FourMomentum[Internal, 1]], 
  (vev^2*FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
    FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 4]]*
    ((1 - xiW)^2*FAFeynAmpDenominator[FAPropagatorDenominator[
        FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1], Sqrt[xiW]*FCGV["MW"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
        Sqrt[xiW]*FCGV["MW"]]]*FAFourVector[-FourMomentum[Internal, 1], 
       Index[Lorentz, 1]]*FAFourVector[FourMomentum[Internal, 1], 
       Index[Lorentz, 2]]*FAFourVector[FourMomentum[Internal, 1] - 
        FourMomentum[Outgoing, 1], Index[Lorentz, 3]]*
      FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
       Index[Lorentz, 4]] + (1 - xiW)*FAFeynAmpDenominator[
       FAPropagatorDenominator[FourMomentum[Internal, 1], FCGV["MW"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], 
        Sqrt[xiW]*FCGV["MW"]]]*FAFourVector[FourMomentum[Internal, 1] - 
        FourMomentum[Outgoing, 1], Index[Lorentz, 3]]*
      FAFourVector[-FourMomentum[Internal, 1] + FourMomentum[Outgoing, 1], 
       Index[Lorentz, 4]]*FAMetricTensor[Index[Lorentz, 1], 
       Index[Lorentz, 2]] + (1 - xiW)*FAFeynAmpDenominator[
       FAPropagatorDenominator[FourMomentum[Internal, 1], FCGV["MW"]], 
       FAPropagatorDenominator[FourMomentum[Internal, 1], 
        Sqrt[xiW]*FCGV["MW"]], FAPropagatorDenominator[
        FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]]]*
      FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 1]]*
      FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 2]]*
      FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]] + 
     FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
        FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
         FourMomentum[Outgoing, 1], FCGV["MW"]]]*FAMetricTensor[
       Index[Lorentz, 1], Index[Lorentz, 2]]*FAMetricTensor[
       Index[Lorentz, 3], Index[Lorentz, 4]])*FCGV["EL"]^4)/(4*sw^4)]]
