import re
s=open('D:/work/papers/llun/wolfram/results/fc_lo_41_1pi_sub.wl',encoding='utf-8').read()
for p in ['Mchi','yl[','yu[','yd[','DiracTrace','SMP["e"]','Pair[','GaugeXi']:
 print(p,s.count(p))
print(sorted(set(re.findall(r'SMP\["([^"]+)"\]',s))))
