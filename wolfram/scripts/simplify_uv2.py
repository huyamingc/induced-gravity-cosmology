import sympy as sp
g,lam,mc,mh,mw,mz,e,s2,v=sp.symbols('g lam mc mh mw mz e s2 v',positive=True)
c2=1-s2
N=(4*c2**2*e**2*(-2*mc**2+2*mh**2+3*mz**2)+4*e**2*(-2*mc**2+2*mh**2+3*mz**2)*s2**2+c2*(8*e**2*(-2*mc**2*(1+s2)+2*mh**2*(1+s2)+3*(mw**2+mz**2*s2))-s2*(-(g**2*(mc**4-12*mh**4))+16*lam*(-3*mc**2+6*mh**2+4*mw**2+2*mz**2)+768*lam**2*v**2)))
# express mw²=e²v²/(4s2), mz²=e²v²/(4s2 c2), mh²=2 lam v²
N1=sp.together(N.subs({mw**2:e**2*v**2/(4*s2), mz**2:e**2*v**2/(4*s2*c2), mh**2:2*lam*v**2}))
N1=sp.factor(sp.cancel(N1))
print('N1=',N1)
print('expanded numerator factor:')
print(sp.factor(sp.together(sp.expand(N1))))
# factor out g? maybe check proportional to (mc²-2mh²)
print('div by mc²-2mh²:', sp.factor(sp.cancel(N1/(mc**2-2*2*lam*v**2))))
