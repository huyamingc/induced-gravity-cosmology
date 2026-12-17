{((I/2)*gchi*Pair[LorentzIndex[Lor1], Momentum[k1]]*SMP["e"])/sw - 
  ((I/2)*gchi*Pair[LorentzIndex[Lor1], Momentum[k2]]*SMP["e"])/sw, 
 ((I/2)*gchi*FeynAmpDenominator[PropagatorDenominator[Momentum[k2 + k3], mz]]*
    Pair[LorentzIndex[Lor1], Momentum[k2]]*Pair[Momentum[k1], 
     Momentum[-k2 - k3]]*SMP["e"])/sw + 
  ((I/2)*gchi*FeynAmpDenominator[PropagatorDenominator[Momentum[k2 + k3], 
      mz]]*Pair[LorentzIndex[Lor1], Momentum[k2 + k3]]*
    Pair[Momentum[k1], Momentum[-k2 - k3]]*SMP["e"])/sw, 
 ((I/4)*gchi*(cw^2 + sw^2)*vev^2*FeynAmpDenominator[
    PropagatorDenominator[Momentum[k2 + k3], mz]]*
   Pair[LorentzIndex[Lor1], Momentum[k1]]*SMP["e"]^3)/(cw^2*sw), 
 ((-1/2*I)*gchi*FeynAmpDenominator[PropagatorDenominator[Momentum[k1 + k3], 
      mw]]*Pair[LorentzIndex[Lor1], Momentum[k1]]*
    Pair[Momentum[k2], Momentum[-k1 - k3]]*SMP["e"])/sw - 
  ((I/2)*gchi*FeynAmpDenominator[PropagatorDenominator[Momentum[k1 + k3], 
      mw]]*Pair[LorentzIndex[Lor1], Momentum[k1 + k3]]*
    Pair[Momentum[k2], Momentum[-k1 - k3]]*SMP["e"])/sw, 
 ((I/8)*gchi*vev^2*FeynAmpDenominator[PropagatorDenominator[
      Momentum[k1 + k2], mw]]*Pair[LorentzIndex[Lor1], Momentum[k1]]*
    SMP["e"]^3)/sw^3 - ((I/8)*gchi*vev^2*FeynAmpDenominator[
     PropagatorDenominator[Momentum[k1 + k2], mw]]*
    Pair[LorentzIndex[Lor1], Momentum[k2]]*SMP["e"]^3)/sw^3}
