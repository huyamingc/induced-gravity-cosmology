from pathlib import Path
p=Path('review_workspace/eval_se_h_deriv.wl'); s=p.read_text(encoding='utf-8')
s=s.replace('fc_se_h_total_s.wl','fc_unitary_se_h_explicit_reduced.wl').replace('"SD ','"UDS ')
Path('review_workspace/eval_unitary_se_explicit_deriv.wl').write_text(s,encoding='utf-8')
print('written')
