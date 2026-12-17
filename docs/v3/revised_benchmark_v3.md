# v3 基准点草案（Higgs 导数通道主导）

日期：2026-12-16

> **后续修正：** 本文件的 37.8 GeV / 5.19e9 / 51.29 / 3.15e-8 / 2.30e10
> 是使用 $N=50$ 的 $m_\chi$ 的一次通过值，后来发现与
> $\lambda_0(N)$ 不自洽。自洽固定点为 $N=51.27796$、
> $T_{\rm reh}=5.01116\times10^9$ GeV、$\Gamma=35.285$ GeV、
> $g=3.20447\times10^{-8}$、$m_\psi=2.34205\times10^{10}$ GeV；
> 以推导 §20、`scripts/chi_to_hh_check.json` 和当前 `main_v3.tex` 为准。

> 这是给下一版正文统一数字用的基准表，不是新的完整论文。
> 它只在“导数 Higgs 通道领头宽度 $\Gamma\simeq37.8$ GeV、
> 从而 $T_{\rm reh}\simeq5.19\times10^9$ GeV”这个**近似**下成立。
> 完整 $\mathcal O(g^2)$ 宽度、精确 mode-equation 重积分和 lattice
> 尚未完成；引用必须带 provisional 限定。

## 从旧 $N=50$ 基准插值到新的 $N=51.29$

旧基准（稿件正文、表格、摘要目前仍用的数字）：
\[
N=50,\quad \lambda_0=6.70\times10^{-8},\quad
r=0.00425,\quad n_s=0.9616,\quad H_{\rm inf}=1.64\times10^{13}\ {\rm GeV}.
\]

新基准（用 `scripts/treh_error_band.json` 的 $N(T)$ 映射以及
`rematch_after_higgs.py` 重匹配）：
\[
N\simeq51.29,\qquad
T_{\rm reh}\simeq5.19\times10^9\ {\rm GeV},
\]
\[
n_s\simeq0.96252,\qquad r\simeq0.004049,\qquad
\lambda_0\simeq6.38\times10^{-8},
\]
\[
H_{\rm inf}\simeq1.599\times10^{13}\ {\rm GeV},\qquad
V_0\simeq4.55\times10^{63}\ {\rm GeV}^4,
\]
\[
m_\chi\simeq3.17\times10^{13}\ {\rm GeV},\qquad
U^{1/4}\simeq8.21\times10^{15}\ {\rm GeV},
\]
\[
g\simeq3.15\times10^{-8},\qquad
m_\psi\simeq2.30\times10^{10}\ {\rm GeV}
\simeq1.44\times10^{-3}H_{\rm inf}.
\]

旧值：$g\simeq1.5\times10^{-7}$、$m_\psi\simeq1.1\times10^{11}$ GeV、
$m_\psi/H_{\rm inf}\simeq6.6\times10^{-3}$。

## 更新的原因

新的树级导数 Higgs 衰变宽度（正确的未重标度 Higgs 动能归一化）
\[
\Gamma_{\chi\to HH}\simeq
\frac{m_\chi^3}{8\pi M_{\rm Pl}^2(6+1/\xi)}
\simeq37.8\ {\rm GeV}
\]
给出 $T_{\rm reh}\simeq5.2\times10^9$ GeV。用旧谱在新 $T_{\rm reh}$ 下
重匹配（$T_{\rm reh}$ 在线性稀释因子中）得到上述 $g,m_\psi$；
全谱重积分未做，但该代码中 $T_{\rm reh}$ 只进入该稀释因子。

## 还不要直接批量替换全文

v2 的正文/表格/结论里这些旧数字出现数十处，并且与
`scripts/verify_numerics.py` 的 152 条 claim、README 的 provenance map
和表格逐格检查绑定。**不能**仅做字符串替换；正式 v3 必须：

1. 把上述新基准登记成新 claim，旧号降为历史基准；
2. 重算或插值所有由 $N$、$\lambda_0$、$H_{\rm inf}$、$g$、$m_\psi$
   派生的表格和数值；
3. 修改摘要/§I/§V/§IX/§X/结论的措辞和所有 “primary point”；
4. 重跑完整 `run_all.py` 或等价的数值与审计；
5. 再用完整 $\mathcal O(g^2)$ 宽度和 mode-equation 定稿。

在完成 1–5 之前，v2 只能算 working revision；摘要里仍是旧的异常通道基准。
