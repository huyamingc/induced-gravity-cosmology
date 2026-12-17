{3*lam*FeynAmpDenominator[PropagatorDenominator[Momentum[q, D], mh]], 
 ((cw^2 + sw^2)^2*(D*FeynAmpDenominator[PropagatorDenominator[Momentum[q, D], 
       mz]] - (1 - xiZ)*FeynAmpDenominator[PropagatorDenominator[
       Momentum[q, D], mz], PropagatorDenominator[Momentum[q, D], 
       mz*Sqrt[xiZ]]]*Pair[Momentum[q, D], Momentum[q, D]])*SMP["e"]^2)/
  (4*cw^2*sw^2), 
 ((D*FeynAmpDenominator[PropagatorDenominator[Momentum[q, D], mw]] - 
    (1 - xiW)*FeynAmpDenominator[PropagatorDenominator[Momentum[q, D], mw], 
      PropagatorDenominator[Momentum[q, D], mw*Sqrt[xiW]]]*
     Pair[Momentum[q, D], Momentum[q, D]])*SMP["e"]^2)/(2*sw^2), 
 DiracTrace[(Me - DiracGamma[Momentum[q, D], D]) . 
    (((-I)*Conjugate[yl[1, 1]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yl[1, 1])/Sqrt[2]) . 
    (Me + DiracGamma[Momentum[p - q, D], D]) . 
    (((-I)*Conjugate[yl[1, 1]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yl[1, 1])/Sqrt[2])]*FeynAmpDenominator[
   PropagatorDenominator[Momentum[q, D], Me], PropagatorDenominator[
    Momentum[-p + q, D], Me]], 
 DiracTrace[(Me - DiracGamma[Momentum[q, D], D]) . 
    (((-I)*Conjugate[yl[2, 1]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yl[1, 2])/Sqrt[2]) . 
    (MMU + DiracGamma[Momentum[p - q, D], D]) . 
    (((-I)*Conjugate[yl[1, 2]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yl[2, 1])/Sqrt[2])]*FeynAmpDenominator[
   PropagatorDenominator[Momentum[q, D], Me], PropagatorDenominator[
    Momentum[-p + q, D], MMU]], 
 DiracTrace[(MMU - DiracGamma[Momentum[q, D], D]) . 
    (((-I)*Conjugate[yl[1, 2]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yl[2, 1])/Sqrt[2]) . 
    (Me + DiracGamma[Momentum[p - q, D], D]) . 
    (((-I)*Conjugate[yl[2, 1]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yl[1, 2])/Sqrt[2])]*FeynAmpDenominator[
   PropagatorDenominator[Momentum[q, D], MMU], PropagatorDenominator[
    Momentum[-p + q, D], Me]], 
 DiracTrace[(MMU - DiracGamma[Momentum[q, D], D]) . 
    (((-I)*Conjugate[yl[2, 2]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yl[2, 2])/Sqrt[2]) . 
    (MMU + DiracGamma[Momentum[p - q, D], D]) . 
    (((-I)*Conjugate[yl[2, 2]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yl[2, 2])/Sqrt[2])]*FeynAmpDenominator[
   PropagatorDenominator[Momentum[q, D], MMU], PropagatorDenominator[
    Momentum[-p + q, D], MMU]], 
 DiracTrace[(Me - DiracGamma[Momentum[q, D], D]) . 
    (((-I)*Conjugate[yl[3, 1]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yl[1, 3])/Sqrt[2]) . 
    (MTA + DiracGamma[Momentum[p - q, D], D]) . 
    (((-I)*Conjugate[yl[1, 3]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yl[3, 1])/Sqrt[2])]*FeynAmpDenominator[
   PropagatorDenominator[Momentum[q, D], Me], PropagatorDenominator[
    Momentum[-p + q, D], MTA]], 
 DiracTrace[(MTA - DiracGamma[Momentum[q, D], D]) . 
    (((-I)*Conjugate[yl[1, 3]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yl[3, 1])/Sqrt[2]) . 
    (Me + DiracGamma[Momentum[p - q, D], D]) . 
    (((-I)*Conjugate[yl[3, 1]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yl[1, 3])/Sqrt[2])]*FeynAmpDenominator[
   PropagatorDenominator[Momentum[q, D], MTA], PropagatorDenominator[
    Momentum[-p + q, D], Me]], 
 DiracTrace[(MMU - DiracGamma[Momentum[q, D], D]) . 
    (((-I)*Conjugate[yl[3, 2]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yl[2, 3])/Sqrt[2]) . 
    (MTA + DiracGamma[Momentum[p - q, D], D]) . 
    (((-I)*Conjugate[yl[2, 3]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yl[3, 2])/Sqrt[2])]*FeynAmpDenominator[
   PropagatorDenominator[Momentum[q, D], MMU], PropagatorDenominator[
    Momentum[-p + q, D], MTA]], 
 DiracTrace[(MTA - DiracGamma[Momentum[q, D], D]) . 
    (((-I)*Conjugate[yl[2, 3]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yl[3, 2])/Sqrt[2]) . 
    (MMU + DiracGamma[Momentum[p - q, D], D]) . 
    (((-I)*Conjugate[yl[3, 2]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yl[2, 3])/Sqrt[2])]*FeynAmpDenominator[
   PropagatorDenominator[Momentum[q, D], MTA], PropagatorDenominator[
    Momentum[-p + q, D], MMU]], 
 DiracTrace[(MTA - DiracGamma[Momentum[q, D], D]) . 
    (((-I)*Conjugate[yl[3, 3]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yl[3, 3])/Sqrt[2]) . 
    (MTA + DiracGamma[Momentum[p - q, D], D]) . 
    (((-I)*Conjugate[yl[3, 3]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yl[3, 3])/Sqrt[2])]*FeynAmpDenominator[
   PropagatorDenominator[Momentum[q, D], MTA], PropagatorDenominator[
    Momentum[-p + q, D], MTA]], 
 DiracTrace[(-DiracGamma[Momentum[q, D], D] + SMP["m_u"]) . 
    (((-I)*Conjugate[yu[1, 1]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yu[1, 1])/Sqrt[2]) . 
    (DiracGamma[Momentum[p - q, D], D] + SMP["m_u"]) . 
    (((-I)*Conjugate[yu[1, 1]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yu[1, 1])/Sqrt[2])]*FeynAmpDenominator[
   PropagatorDenominator[Momentum[q, D], SMP["m_u"]], 
   PropagatorDenominator[Momentum[-p + q, D], SMP["m_u"]]], 
 DiracTrace[(-DiracGamma[Momentum[q, D], D] + SMP["m_u"]) . 
    (((-I)*Conjugate[yu[2, 1]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yu[1, 2])/Sqrt[2]) . 
    (DiracGamma[Momentum[p - q, D], D] + SMP["m_c"]) . 
    (((-I)*Conjugate[yu[1, 2]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yu[2, 1])/Sqrt[2])]*FeynAmpDenominator[
   PropagatorDenominator[Momentum[q, D], SMP["m_u"]], 
   PropagatorDenominator[Momentum[-p + q, D], SMP["m_c"]]], 
 DiracTrace[(-DiracGamma[Momentum[q, D], D] + SMP["m_c"]) . 
    (((-I)*Conjugate[yu[1, 2]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yu[2, 1])/Sqrt[2]) . 
    (DiracGamma[Momentum[p - q, D], D] + SMP["m_u"]) . 
    (((-I)*Conjugate[yu[2, 1]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yu[1, 2])/Sqrt[2])]*FeynAmpDenominator[
   PropagatorDenominator[Momentum[q, D], SMP["m_c"]], 
   PropagatorDenominator[Momentum[-p + q, D], SMP["m_u"]]], 
 DiracTrace[(-DiracGamma[Momentum[q, D], D] + SMP["m_c"]) . 
    (((-I)*Conjugate[yu[2, 2]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yu[2, 2])/Sqrt[2]) . 
    (DiracGamma[Momentum[p - q, D], D] + SMP["m_c"]) . 
    (((-I)*Conjugate[yu[2, 2]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yu[2, 2])/Sqrt[2])]*FeynAmpDenominator[
   PropagatorDenominator[Momentum[q, D], SMP["m_c"]], 
   PropagatorDenominator[Momentum[-p + q, D], SMP["m_c"]]], 
 DiracTrace[(-DiracGamma[Momentum[q, D], D] + SMP["m_u"]) . 
    (((-I)*Conjugate[yu[3, 1]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yu[1, 3])/Sqrt[2]) . 
    (DiracGamma[Momentum[p - q, D], D] + SMP["m_t"]) . 
    (((-I)*Conjugate[yu[1, 3]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yu[3, 1])/Sqrt[2])]*FeynAmpDenominator[
   PropagatorDenominator[Momentum[q, D], SMP["m_u"]], 
   PropagatorDenominator[Momentum[-p + q, D], SMP["m_t"]]], 
 DiracTrace[(-DiracGamma[Momentum[q, D], D] + SMP["m_t"]) . 
    (((-I)*Conjugate[yu[1, 3]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yu[3, 1])/Sqrt[2]) . 
    (DiracGamma[Momentum[p - q, D], D] + SMP["m_u"]) . 
    (((-I)*Conjugate[yu[3, 1]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yu[1, 3])/Sqrt[2])]*FeynAmpDenominator[
   PropagatorDenominator[Momentum[q, D], SMP["m_t"]], 
   PropagatorDenominator[Momentum[-p + q, D], SMP["m_u"]]], 
 DiracTrace[(-DiracGamma[Momentum[q, D], D] + SMP["m_c"]) . 
    (((-I)*Conjugate[yu[3, 2]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yu[2, 3])/Sqrt[2]) . 
    (DiracGamma[Momentum[p - q, D], D] + SMP["m_t"]) . 
    (((-I)*Conjugate[yu[2, 3]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yu[3, 2])/Sqrt[2])]*FeynAmpDenominator[
   PropagatorDenominator[Momentum[q, D], SMP["m_c"]], 
   PropagatorDenominator[Momentum[-p + q, D], SMP["m_t"]]], 
 DiracTrace[(-DiracGamma[Momentum[q, D], D] + SMP["m_t"]) . 
    (((-I)*Conjugate[yu[2, 3]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yu[3, 2])/Sqrt[2]) . 
    (DiracGamma[Momentum[p - q, D], D] + SMP["m_c"]) . 
    (((-I)*Conjugate[yu[3, 2]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yu[2, 3])/Sqrt[2])]*FeynAmpDenominator[
   PropagatorDenominator[Momentum[q, D], SMP["m_t"]], 
   PropagatorDenominator[Momentum[-p + q, D], SMP["m_c"]]], 
 DiracTrace[(-DiracGamma[Momentum[q, D], D] + SMP["m_t"]) . 
    (((-I)*Conjugate[yu[3, 3]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yu[3, 3])/Sqrt[2]) . 
    (DiracGamma[Momentum[p - q, D], D] + SMP["m_t"]) . 
    (((-I)*Conjugate[yu[3, 3]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yu[3, 3])/Sqrt[2])]*FeynAmpDenominator[
   PropagatorDenominator[Momentum[q, D], SMP["m_t"]], 
   PropagatorDenominator[Momentum[-p + q, D], SMP["m_t"]]], 
 DiracTrace[(-DiracGamma[Momentum[q, D], D] + SMP["m_d"]) . 
    (((-I)*Conjugate[yd[1, 1]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yd[1, 1])/Sqrt[2]) . 
    (DiracGamma[Momentum[p - q, D], D] + SMP["m_d"]) . 
    (((-I)*Conjugate[yd[1, 1]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yd[1, 1])/Sqrt[2])]*FeynAmpDenominator[
   PropagatorDenominator[Momentum[q, D], SMP["m_d"]], 
   PropagatorDenominator[Momentum[-p + q, D], SMP["m_d"]]], 
 DiracTrace[(-DiracGamma[Momentum[q, D], D] + SMP["m_d"]) . 
    (((-I)*Conjugate[yd[2, 1]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yd[1, 2])/Sqrt[2]) . 
    (DiracGamma[Momentum[p - q, D], D] + SMP["m_s"]) . 
    (((-I)*Conjugate[yd[1, 2]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yd[2, 1])/Sqrt[2])]*FeynAmpDenominator[
   PropagatorDenominator[Momentum[q, D], SMP["m_d"]], 
   PropagatorDenominator[Momentum[-p + q, D], SMP["m_s"]]], 
 DiracTrace[(-DiracGamma[Momentum[q, D], D] + SMP["m_s"]) . 
    (((-I)*Conjugate[yd[1, 2]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yd[2, 1])/Sqrt[2]) . 
    (DiracGamma[Momentum[p - q, D], D] + SMP["m_d"]) . 
    (((-I)*Conjugate[yd[2, 1]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yd[1, 2])/Sqrt[2])]*FeynAmpDenominator[
   PropagatorDenominator[Momentum[q, D], SMP["m_s"]], 
   PropagatorDenominator[Momentum[-p + q, D], SMP["m_d"]]], 
 DiracTrace[(-DiracGamma[Momentum[q, D], D] + SMP["m_s"]) . 
    (((-I)*Conjugate[yd[2, 2]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yd[2, 2])/Sqrt[2]) . 
    (DiracGamma[Momentum[p - q, D], D] + SMP["m_s"]) . 
    (((-I)*Conjugate[yd[2, 2]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yd[2, 2])/Sqrt[2])]*FeynAmpDenominator[
   PropagatorDenominator[Momentum[q, D], SMP["m_s"]], 
   PropagatorDenominator[Momentum[-p + q, D], SMP["m_s"]]], 
 DiracTrace[(-DiracGamma[Momentum[q, D], D] + SMP["m_d"]) . 
    (((-I)*Conjugate[yd[3, 1]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yd[1, 3])/Sqrt[2]) . 
    (DiracGamma[Momentum[p - q, D], D] + SMP["m_b"]) . 
    (((-I)*Conjugate[yd[1, 3]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yd[3, 1])/Sqrt[2])]*FeynAmpDenominator[
   PropagatorDenominator[Momentum[q, D], SMP["m_d"]], 
   PropagatorDenominator[Momentum[-p + q, D], SMP["m_b"]]], 
 DiracTrace[(-DiracGamma[Momentum[q, D], D] + SMP["m_b"]) . 
    (((-I)*Conjugate[yd[1, 3]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yd[3, 1])/Sqrt[2]) . 
    (DiracGamma[Momentum[p - q, D], D] + SMP["m_d"]) . 
    (((-I)*Conjugate[yd[3, 1]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yd[1, 3])/Sqrt[2])]*FeynAmpDenominator[
   PropagatorDenominator[Momentum[q, D], SMP["m_b"]], 
   PropagatorDenominator[Momentum[-p + q, D], SMP["m_d"]]], 
 DiracTrace[(-DiracGamma[Momentum[q, D], D] + SMP["m_s"]) . 
    (((-I)*Conjugate[yd[3, 2]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yd[2, 3])/Sqrt[2]) . 
    (DiracGamma[Momentum[p - q, D], D] + SMP["m_b"]) . 
    (((-I)*Conjugate[yd[2, 3]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yd[3, 2])/Sqrt[2])]*FeynAmpDenominator[
   PropagatorDenominator[Momentum[q, D], SMP["m_s"]], 
   PropagatorDenominator[Momentum[-p + q, D], SMP["m_b"]]], 
 DiracTrace[(-DiracGamma[Momentum[q, D], D] + SMP["m_b"]) . 
    (((-I)*Conjugate[yd[2, 3]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yd[3, 2])/Sqrt[2]) . 
    (DiracGamma[Momentum[p - q, D], D] + SMP["m_s"]) . 
    (((-I)*Conjugate[yd[3, 2]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yd[2, 3])/Sqrt[2])]*FeynAmpDenominator[
   PropagatorDenominator[Momentum[q, D], SMP["m_b"]], 
   PropagatorDenominator[Momentum[-p + q, D], SMP["m_s"]]], 
 DiracTrace[(-DiracGamma[Momentum[q, D], D] + SMP["m_b"]) . 
    (((-I)*Conjugate[yd[3, 3]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yd[3, 3])/Sqrt[2]) . 
    (DiracGamma[Momentum[p - q, D], D] + SMP["m_b"]) . 
    (((-I)*Conjugate[yd[3, 3]]*DiracGamma[7])/Sqrt[2] - 
     (I*DiracGamma[6]*yd[3, 3])/Sqrt[2])]*FeynAmpDenominator[
   PropagatorDenominator[Momentum[q, D], SMP["m_b"]], 
   PropagatorDenominator[Momentum[-p + q, D], SMP["m_b"]]], 
 18*lam^2*vev^2*FeynAmpDenominator[PropagatorDenominator[Momentum[q, D], mh], 
   PropagatorDenominator[Momentum[-p + q, D], mh]], 
 gchi^2*FeynAmpDenominator[PropagatorDenominator[Momentum[q, D], mh], 
   PropagatorDenominator[Momentum[-p + q, D], Mchi]]*
  Pair[Momentum[p, D], Momentum[q, D]]^2, 
 ((cw^2 + sw^2)^4*vev^2*
   (D*FeynAmpDenominator[PropagatorDenominator[Momentum[q, D], mz], 
      PropagatorDenominator[Momentum[-p + q, D], mz]] + 
    (1 - xiZ)*FeynAmpDenominator[PropagatorDenominator[Momentum[q, D], mz], 
      PropagatorDenominator[Momentum[-p + q, D], mz], 
      PropagatorDenominator[Momentum[-p + q, D], mz*Sqrt[xiZ]]]*
     Pair[Momentum[p - q, D], Momentum[-p + q, D]] - 
    (1 - xiZ)*FeynAmpDenominator[PropagatorDenominator[Momentum[q, D], mz], 
      PropagatorDenominator[Momentum[q, D], mz*Sqrt[xiZ]], 
      PropagatorDenominator[Momentum[-p + q, D], mz]]*
     Pair[Momentum[q, D], Momentum[q, D]] - 
    (1 - xiZ)^2*FeynAmpDenominator[PropagatorDenominator[Momentum[q, D], mz], 
      PropagatorDenominator[Momentum[q, D], mz*Sqrt[xiZ]], 
      PropagatorDenominator[Momentum[-p + q, D], mz], 
      PropagatorDenominator[Momentum[-p + q, D], mz*Sqrt[xiZ]]]*
     Pair[Momentum[p - q, D], Momentum[q, D]]*Pair[Momentum[q, D], 
      Momentum[-p + q, D]])*SMP["e"]^4)/(8*cw^4*sw^4), 
 (vev^2*(D*FeynAmpDenominator[PropagatorDenominator[Momentum[q, D], mw], 
      PropagatorDenominator[Momentum[-p + q, D], mw]] + 
    (1 - xiW)*FeynAmpDenominator[PropagatorDenominator[Momentum[q, D], mw], 
      PropagatorDenominator[Momentum[-p + q, D], mw], 
      PropagatorDenominator[Momentum[-p + q, D], mw*Sqrt[xiW]]]*
     Pair[Momentum[p - q, D], Momentum[-p + q, D]] - 
    (1 - xiW)*FeynAmpDenominator[PropagatorDenominator[Momentum[q, D], mw], 
      PropagatorDenominator[Momentum[q, D], mw*Sqrt[xiW]], 
      PropagatorDenominator[Momentum[-p + q, D], mw]]*
     Pair[Momentum[q, D], Momentum[q, D]] - 
    (1 - xiW)^2*FeynAmpDenominator[PropagatorDenominator[Momentum[q, D], mw], 
      PropagatorDenominator[Momentum[q, D], mw*Sqrt[xiW]], 
      PropagatorDenominator[Momentum[-p + q, D], mw], 
      PropagatorDenominator[Momentum[-p + q, D], mw*Sqrt[xiW]]]*
     Pair[Momentum[p - q, D], Momentum[q, D]]*Pair[Momentum[q, D], 
      Momentum[-p + q, D]])*SMP["e"]^4)/(4*sw^4)}
