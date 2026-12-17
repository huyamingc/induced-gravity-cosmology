from pathlib import Path
s=Path('review_workspace/reduce_unitary_se_explicit.wl').read_text(encoding='utf-8')
s=s.replace('red = ConstantArray[0, Length[amps2]];','red = Get["D:/work/papers/llun/D:/work/papers/llun/wolfram/results/fc_unitary_se_h_explicit_reduced_partial.wl"];\nPrint["RUSE partial nonzero=", Count[red, _?(# =!= 0 &)]];')
s=s.replace('r = TID[a, q, ToPaVe -> True];','r = TID[a, q, ToPaVe -> True, TimeConstrained -> 300, UsePaVeBasis -> True];')
s=s.replace('{i, Length[amps2]}','{i, 33, 34}')
Path('review_workspace/finish_unitary_se_explicit.wl').write_text(s,encoding='utf-8')
print('written')
