import re
s=open('D:/work/papers/llun/wolfram/results/fc_se_h_sub.wl',encoding='utf-8').read()
print('SMP names:',sorted(set(re.findall(r'SMP\["([^"]+)"\]',s))))
print('yl args:',sorted(set(re.findall(r'yl\[[0-9, ]+\]',s)))[:20])
print('yu args:',sorted(set(re.findall(r'yu\[[0-9, ]+\]',s)))[:20])
print('yd args:',sorted(set(re.findall(r'yd\[[0-9, ]+\]',s)))[:20])
print('mass-like capitals:',sorted(set(re.findall(r'\b(?:Me|MMU|MTA|MU|MC|MT|MD|MS|MB|Mchi)\b',s))))
