{-1/2*(gchi*Pair[LorentzIndex[Lor1], Momentum[k1]]*SMP["e"])/sw + 
  (gchi*Pair[LorentzIndex[Lor1], Momentum[k2]]*SMP["e"])/(2*sw), 
 -1/2*(gchi*FeynAmpDenominator[PropagatorDenominator[Momentum[k2 + k3], mh]]*
     Pair[LorentzIndex[Lor1], Momentum[k2]]*Pair[Momentum[k1], 
      Momentum[-k2 - k3]]*SMP["e"])/sw - 
  (gchi*FeynAmpDenominator[PropagatorDenominator[Momentum[k2 + k3], mh]]*
    Pair[LorentzIndex[Lor1], Momentum[k2 + k3]]*Pair[Momentum[k1], 
     Momentum[-k2 - k3]]*SMP["e"])/(2*sw), 
 (gchi*FeynAmpDenominator[PropagatorDenominator[Momentum[k1 + k3], mw]]*
    Pair[LorentzIndex[Lor1], Momentum[k1]]*Pair[Momentum[k2], 
     Momentum[-k1 - k3]]*SMP["e"])/(2*sw) - 
  (gchi*FeynAmpDenominator[PropagatorDenominator[Momentum[k1 + k3], mw]]*
    Pair[LorentzIndex[Lor1], Momentum[-k1 - k3]]*
    Pair[Momentum[k2], Momentum[-k1 - k3]]*SMP["e"])/(2*sw), 
 (gchi*vev^2*FeynAmpDenominator[PropagatorDenominator[Momentum[k1 + k3], mw]]*
   Pair[LorentzIndex[Lor1], Momentum[k2]]*SMP["e"]^3)/(4*sw^3), 
 (gchi*lam*vev^2*FeynAmpDenominator[PropagatorDenominator[Momentum[k1 + k2], 
     mw]]*Pair[LorentzIndex[Lor1], Momentum[k1 + k2]]*SMP["e"])/sw, 
 -1/8*(gchi*vev^2*FeynAmpDenominator[PropagatorDenominator[Momentum[k1 + k2], 
       mw]]*Pair[LorentzIndex[Lor1], Momentum[k1]]*SMP["e"]^3)/sw^3 + 
  (gchi*vev^2*FeynAmpDenominator[PropagatorDenominator[Momentum[k1 + k2], 
      mw]]*Pair[LorentzIndex[Lor1], Momentum[k2]]*SMP["e"]^3)/(8*sw^3)}
