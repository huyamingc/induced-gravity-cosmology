from pathlib import Path
s=Path('D:/work/papers/llun/wolfram/results/smchi_diags1.input.txt').read_text(encoding='utf-8')
def close(s,i):
 d=0
 for k in range(i,len(s)):
  if s[k]=='[': d+=1
  elif s[k]==']':
   d-=1
   if d==0:return k
import re
starts=[m.start() for m in re.finditer(r'Topology\[\d+\]\[',s)]
for j,st in enumerate(starts,1):
 # expression wraps Topology[n][...][...], get to where " -> Insertions" at depth0
 p=st+len('Topology[')
 # find first '[' after type digit
 q=s.index('[',p)
 e=close(s,q)
 txt=s[st:e+1]
 print('\nTOP',j,'particle graphs',end=' ')
 k=s.find('Insertions[Particles]',e)
 nxt=starts[j] if j<len(starts) else len(s)
 part=s[e:nxt]
 print(part.count('Particles =='))
 print(txt.replace(', Propagator','\n  Propagator'))
