from pathlib import Path
p=Path('review_workspace/reduce_se_h.wl')
s=p.read_text(encoding='utf-8')
s=s.replace('fc_se_h_sub.wl','fc_unitary_se_h_sub.wl').replace('fc_se_h_reduced_partial.wl','fc_unitary_se_h_reduced_partial.wl').replace('fc_se_h_reduced.wl','fc_unitary_se_h_reduced.wl').replace('RSH','RUSH')
Path('review_workspace/reduce_unitary_se_h.wl').write_text(s,encoding='utf-8')
print(s[:400])
