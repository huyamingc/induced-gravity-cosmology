import re
s=open('D:/work/papers/llun/wolfram/results/fc_lo_11_pave_raw.wl',encoding='utf-8').read()
pairs=sorted(set(re.findall(r'Pair\[Momentum\[[^\]]+\], Momentum\[[^\]]+\]\]',s)))
print('\n'.join(pairs))
# normalize whitespace/newlines for print
s2=re.sub(r'\s+',' ',s)
for m in sorted(set(re.findall(r'(?:A0|B0|C0)\[[^\]]*',s2))): print(m[:250])
