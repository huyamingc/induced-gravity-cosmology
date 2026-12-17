import sympy as sp
g,lam,mc,mh,mw,mz,e,cw,sw,v=sp.symbols('g lam mc mh mw mz e cw sw v',positive=True)
N=(4*cw**4*e**2*(-2*mc**2+2*mh**2+3*mz**2)+4*e**2*(-2*mc**2+2*mh**2+3*mz**2)*sw**4+cw**2*(8*e**2*(-2*mc**2*(1+sw**2)+2*mh**2*(1+sw**2)+3*(mw**2+mz**2*sw**2))-sw**2*(-(g**2*(mc**4-12*mh**4))+16*lam*(-3*mc**2+6*mh**2+4*mw**2+2*mz**2)+768*lam**2*v**2)))
subs={mw**2:e**2*v**2/(4*sw**2), mz**2:e**2*v**2/(4*sw**2*cw**2), mh**2:2*lam*v**2, cw**2:1-sw**2}
print(sp.simplify(sp.expand(N.subs(subs))))
print(sp.factor(sp.together(N.subs(subs))))
# sequential with cw2
n=sp.expand(N)
n=n.subs({mw**2:e**2*v**2/(4*sw**2), mz**2:e**2*v**2/(4*sw**2*cw**2), mh**2:2*lam*v**2})
n=sp.expand(n.subs(cw**2,1-sw**2))
print('after',sp.factor(n))
