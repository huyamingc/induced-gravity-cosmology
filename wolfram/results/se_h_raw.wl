FAFeynAmpList[Process -> {{S[1], FourMomentum[Incoming, 1], FCGV["MH"], 
      {}}} -> {{S[1], FourMomentum[Outgoing, 1], FCGV["MH"], {}}}, 
  Model -> {"SMchi_FA"}, GenericModel -> {"SMchi_FA"}, 
  AmplitudeLevel -> {Particles}, ExcludeParticles -> {}, 
  ExcludeFieldPoints -> {}, LastSelections -> {}][
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 1, Number == 1], 
  Integral[FourMomentum[Internal, 1]], 
  3*lam*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MH"]]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 2, Number == 2], 
  Integral[FourMomentum[Internal, 1]], 
  lam*FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MZ"]]]], FAFeynAmp[GraphID[Topology == 1, Generic == 1, 
   Particles == 3, Number == 3], Integral[FourMomentum[Internal, 1]], 
  2*lam*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MW"]]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 1, Number == 4], 
  Integral[FourMomentum[Internal, 1]], 
  ((cw^2 + sw^2)^2*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MZ"]]]*
    FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]^2*FCGV["EL"]^2)/
   (4*cw^2*sw^2)], FAFeynAmp[GraphID[Topology == 1, Generic == 2, 
   Particles == 2, Number == 5], Integral[FourMomentum[Internal, 1]], 
  (FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
      FCGV["MW"]]]*FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]^2*
    FCGV["EL"]^2)/(2*sw^2)], FAFeynAmp[GraphID[Topology == 1, Generic == 1, 
   Particles == 1, Number == 6], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     Me], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], Me]]*
   MatrixTrace[FANonCommutative[Me + FADiracSlash[
       -FourMomentum[Internal, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc48L[1, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc48R[1, 1], 
    FANonCommutative[Me + FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc48L[1, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc48R[1, 1]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 2, Number == 7], 
  Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     Me], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], MMU]]*
   MatrixTrace[FANonCommutative[Me + FADiracSlash[
       -FourMomentum[Internal, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc48L[1, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc48R[1, 2], 
    FANonCommutative[MMU + FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc48L[2, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc48R[2, 1]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 3, Number == 8], 
  Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     MMU], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], Me]]*
   MatrixTrace[FANonCommutative[MMU + FADiracSlash[
       -FourMomentum[Internal, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc48L[2, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc48R[2, 1], 
    FANonCommutative[Me + FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc48L[1, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc48R[1, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 4, Number == 9], 
  Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     MMU], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], MMU]]*
   MatrixTrace[FANonCommutative[MMU + FADiracSlash[
       -FourMomentum[Internal, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc48L[2, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc48R[2, 2], 
    FANonCommutative[MMU + FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc48L[2, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc48R[2, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 5, 
   Number == 10], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     Me], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], MTA]]*
   MatrixTrace[FANonCommutative[Me + FADiracSlash[
       -FourMomentum[Internal, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc48L[1, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc48R[1, 3], 
    FANonCommutative[MTA + FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc48L[3, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc48R[3, 1]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 6, 
   Number == 11], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     MTA], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], Me]]*
   MatrixTrace[FANonCommutative[MTA + FADiracSlash[
       -FourMomentum[Internal, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc48L[3, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc48R[3, 1], 
    FANonCommutative[Me + FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc48L[1, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc48R[1, 3]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 7, 
   Number == 12], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     MMU], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], MTA]]*
   MatrixTrace[FANonCommutative[MMU + FADiracSlash[
       -FourMomentum[Internal, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc48L[2, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc48R[2, 3], 
    FANonCommutative[MTA + FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc48L[3, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc48R[3, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 8, 
   Number == 13], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     MTA], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], MMU]]*
   MatrixTrace[FANonCommutative[MTA + FADiracSlash[
       -FourMomentum[Internal, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc48L[3, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc48R[3, 2], 
    FANonCommutative[MMU + FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc48L[2, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc48R[2, 3]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 9, 
   Number == 14], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     MTA], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], MTA]]*
   MatrixTrace[FANonCommutative[MTA + FADiracSlash[
       -FourMomentum[Internal, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc48L[3, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc48R[3, 3], 
    FANonCommutative[MTA + FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc48L[3, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc48R[3, 3]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 10, 
   Number == 15], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MU"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MU"]]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MU"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc51L[1, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc51R[1, 1], 
    FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]] + FCGV["MU"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc51L[1, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc51R[1, 1]]*
   SumOver[Index[Colour, 3], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 11, 
   Number == 16], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MU"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MC"]]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MU"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc51L[1, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc51R[1, 2], 
    FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]] + FCGV["MC"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc51L[2, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc51R[2, 1]]*
   SumOver[Index[Colour, 3], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 12, 
   Number == 17], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MC"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MU"]]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MC"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc51L[2, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc51R[2, 1], 
    FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]] + FCGV["MU"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc51L[1, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc51R[1, 2]]*
   SumOver[Index[Colour, 3], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 13, 
   Number == 18], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MC"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MC"]]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MC"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc51L[2, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc51R[2, 2], 
    FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]] + FCGV["MC"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc51L[2, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc51R[2, 2]]*
   SumOver[Index[Colour, 3], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 14, 
   Number == 19], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MU"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MT"]]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MU"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc51L[1, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc51R[1, 3], 
    FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]] + FCGV["MT"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc51L[3, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc51R[3, 1]]*
   SumOver[Index[Colour, 3], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 15, 
   Number == 20], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MT"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MU"]]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MT"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc51L[3, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc51R[3, 1], 
    FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]] + FCGV["MU"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc51L[1, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc51R[1, 3]]*
   SumOver[Index[Colour, 3], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 16, 
   Number == 21], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MC"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MT"]]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MC"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc51L[2, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc51R[2, 3], 
    FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]] + FCGV["MT"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc51L[3, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc51R[3, 2]]*
   SumOver[Index[Colour, 3], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 17, 
   Number == 22], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MT"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MC"]]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MT"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc51L[3, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc51R[3, 2], 
    FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]] + FCGV["MC"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc51L[2, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc51R[2, 3]]*
   SumOver[Index[Colour, 3], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 18, 
   Number == 23], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MT"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MT"]]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MT"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc51L[3, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc51R[3, 3], 
    FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]] + FCGV["MT"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc51L[3, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc51R[3, 3]]*
   SumOver[Index[Colour, 3], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 19, 
   Number == 24], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MD"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MD"]]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MD"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc45L[1, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc45R[1, 1], 
    FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]] + FCGV["MD"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc45L[1, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc45R[1, 1]]*
   SumOver[Index[Colour, 3], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 20, 
   Number == 25], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MD"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MS"]]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MD"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc45L[1, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc45R[1, 2], 
    FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]] + FCGV["MS"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc45L[2, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc45R[2, 1]]*
   SumOver[Index[Colour, 3], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 21, 
   Number == 26], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MS"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MD"]]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MS"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc45L[2, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc45R[2, 1], 
    FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]] + FCGV["MD"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc45L[1, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc45R[1, 2]]*
   SumOver[Index[Colour, 3], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 22, 
   Number == 27], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MS"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MS"]]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MS"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc45L[2, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc45R[2, 2], 
    FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]] + FCGV["MS"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc45L[2, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc45R[2, 2]]*
   SumOver[Index[Colour, 3], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 23, 
   Number == 28], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MD"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MB"]]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MD"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc45L[1, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc45R[1, 3], 
    FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]] + FCGV["MB"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc45L[3, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc45R[3, 1]]*
   SumOver[Index[Colour, 3], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 24, 
   Number == 29], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MB"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MD"]]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MB"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc45L[3, 1] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc45R[3, 1], 
    FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]] + FCGV["MD"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc45L[1, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc45R[1, 3]]*
   SumOver[Index[Colour, 3], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 25, 
   Number == 30], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MS"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MB"]]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MS"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc45L[2, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc45R[2, 3], 
    FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]] + FCGV["MB"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc45L[3, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc45R[3, 2]]*
   SumOver[Index[Colour, 3], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 26, 
   Number == 31], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MB"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MS"]]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MB"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc45L[3, 2] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc45R[3, 2], 
    FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]] + FCGV["MS"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc45L[2, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc45R[2, 3]]*
   SumOver[Index[Colour, 3], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 1, Particles == 27, 
   Number == 32], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MB"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MB"]]]*
   MatrixTrace[FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1]] + 
      FCGV["MB"]], I*FANonCommutative[FAChiralityProjector[-1]]*gc45L[3, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc45R[3, 3], 
    FANonCommutative[FADiracSlash[-FourMomentum[Internal, 1] + 
        FourMomentum[Outgoing, 1]] + FCGV["MB"]], 
    I*FANonCommutative[FAChiralityProjector[-1]]*gc45L[3, 3] + 
     I*FANonCommutative[FAChiralityProjector[1]]*gc45R[3, 3]]*
   SumOver[Index[Colour, 3], 3]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 1, 
   Number == 33], Integral[FourMomentum[Internal, 1]], 
  (gc9^2*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MH"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MH"]]])/
   2], FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 2, 
   Number == 34], Integral[FourMomentum[Internal, 1]], 
  (gc7^2*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MZ"]]])/
   2], FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 3, 
   Number == 35], Integral[FourMomentum[Internal, 1]], 
  gc8^2*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
     FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 2, Particles == 4, 
   Number == 36], Integral[FourMomentum[Internal, 1]], 
  gc16^2*FAFeynAmpDenominator[FAPropagatorDenominator[
     FourMomentum[Internal, 1], FCGV["MH"]], FAPropagatorDenominator[
     FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], Mchi]]*
   FAScalarProduct[FourMomentum[Incoming, 1], -FourMomentum[Internal, 1]]*
   FAScalarProduct[FourMomentum[Internal, 1], -FourMomentum[Outgoing, 1]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 3, Particles == 1, 
   Number == 37], Integral[FourMomentum[Internal, 1]], 
  -1/16*((cw^2 + sw^2)^4*vev^2*FAFeynAmpDenominator[FAPropagatorDenominator[
       FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MZ"]]]*
     FCGV["EL"]^4)/(cw^4*sw^4)], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 3, Particles == 2, 
   Number == 38], Integral[FourMomentum[Internal, 1]], 
  -1/16*(vev^2*FAFeynAmpDenominator[FAPropagatorDenominator[
       FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]]]*
     FCGV["EL"]^4)/sw^4], FAFeynAmp[GraphID[Topology == 1, Generic == 3, 
   Particles == 3, Number == 39], Integral[FourMomentum[Internal, 1]], 
  -1/16*(vev^2*FAFeynAmpDenominator[FAPropagatorDenominator[
       FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
       FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]]]*
     FCGV["EL"]^4)/sw^4], FAFeynAmp[GraphID[Topology == 1, Generic == 4, 
   Particles == 1, Number == 40], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MZ"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MZ"]]]*
   (gc90*FAFourVector[FourMomentum[Incoming, 1], Index[Lorentz, 1]] + 
    gc90*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]])*
   (gc90*FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 2]] + 
    gc90*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 2]])*
   FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 4, Particles == 2, 
   Number == 41], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MW"]]]*
   (gc72*FAFourVector[FourMomentum[Incoming, 1], Index[Lorentz, 1]] + 
    gc72*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]])*
   (gc60*FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 2]] + 
    gc60*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 2]])*
   FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 4, Particles == 3, 
   Number == 42], Integral[FourMomentum[Internal, 1]], 
  FAFeynAmpDenominator[FAPropagatorDenominator[FourMomentum[Internal, 1], 
     FCGV["MW"]], FAPropagatorDenominator[FourMomentum[Internal, 1] - 
      FourMomentum[Outgoing, 1], FCGV["MW"]]]*
   (gc60*FAFourVector[FourMomentum[Incoming, 1], Index[Lorentz, 1]] + 
    gc60*FAFourVector[FourMomentum[Internal, 1], Index[Lorentz, 1]])*
   (gc72*FAFourVector[-FourMomentum[Internal, 1], Index[Lorentz, 2]] + 
    gc72*FAFourVector[-FourMomentum[Outgoing, 1], Index[Lorentz, 2]])*
   FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]], 
 FAFeynAmp[GraphID[Topology == 1, Generic == 5, Particles == 1, 
   Number == 43], Integral[FourMomentum[Internal, 1]], 
  ((cw^2 + sw^2)^4*vev^2*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MZ"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MZ"]]]*
    FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
    FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
    FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 4]]*
    FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]]*FCGV["EL"]^4)/
   (8*cw^4*sw^4)], FAFeynAmp[GraphID[Topology == 1, Generic == 5, 
   Particles == 2, Number == 44], Integral[FourMomentum[Internal, 1]], 
  (vev^2*FAFeynAmpDenominator[FAPropagatorDenominator[
      FourMomentum[Internal, 1], FCGV["MW"]], FAPropagatorDenominator[
      FourMomentum[Internal, 1] - FourMomentum[Outgoing, 1], FCGV["MW"]]]*
    FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 2]]*
    FAMetricTensor[Index[Lorentz, 1], Index[Lorentz, 3]]*
    FAMetricTensor[Index[Lorentz, 2], Index[Lorentz, 4]]*
    FAMetricTensor[Index[Lorentz, 3], Index[Lorentz, 4]]*FCGV["EL"]^4)/
   (4*sw^4)]]
