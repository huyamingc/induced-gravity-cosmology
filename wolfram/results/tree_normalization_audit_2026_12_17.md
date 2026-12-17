# 树级 χ→HH 归一化复核：当前公式少了一个因子 4

2026-12-17 15:50 发现；**16:00 已应用修正**。本报告保留发现时的推导；
当前 `main.tex`、v3 gates、README 和 scripts 已改为正确的 8π 归一化。
可复现脚本：`scripts/audit_tree_normalization.py` →
`scripts/tree_normalization_recheck.json`。新 tex SHA-256
`ffff888c3c4f51921787e99093a0ec034ba56247669ac2c537138386a80c948d`，
新 PDF `b502c9456206f115751413436ade56f6ea952e4c4b20a10a3220ef2461afd1ae`。
（2026-12-17 17:20 修旧 T_reh 比值；17:35 加入 Sudakov inclusive 段；
18:15 加 simplified-model 限定；19:55 加入 hybrid EFT scheme 段；
树级数字本身未变。）

## 1. 推导

主稿 Eq. (789)（`eq:LkinH`）给出

\[
\mathcal L_{\rm kin}=\frac12(\partial\chi)^2+\Omega^{-2}|D_\mu H|^2,
\qquad
\varphi=\ln(\Phi/\PhiV),\quad
\Omega=e^\varphi,\quad
\frac{d\chi}{d\varphi}=\MP\sqrt{6+1/\xi}.
\]

因此

\[
\varphi=\frac{\chi}{f},\qquad
f\equiv \MP\sqrt{6+1/\xi},\qquad
\Omega^{-2}=e^{-2\varphi}
=1-\frac{2\chi}{f}+O(\chi^2).
\]

所以 \(|DH|^2\) 前的线性耦合是

\[
\mathcal L\supset -\frac{2\chi}{f}|D_\mu H|^2
\equiv -2g_\chi\,\chi|D_\mu H|^2,
\qquad g_\chi=\frac1f=\frac1{\MP\sqrt{6+1/\xi}}.
\]

对单个实分量 \(h\)（\(H=(0,(v+h)/\sqrt2)\)），
\(|DH|^2\supset\frac12(\partial h)^2\)，于是

\[
\mathcal L\supset -\frac{\chi}{f}(\partial h)^2
= -g_\chi\chi(\partial h)^2 .
\]

导数顶点的两个全同 Wick 收缩给出

\[
i\mathcal M_{\chi hh}=2i g_\chi\,p_1\!\cdot p_2,
\qquad
|\mathcal M|_{\rm on-shell}=g_\chi(m_\chi^2-2m_h^2)
\quad(\text{不是 }g_\chi(m_\chi^2-2m_h^2)/2).
\]

单分量（含全同末态 \(1/2\)）宽度为 \(g_\chi^2m_\chi^3/(32\pi)\)，
四个实分量的总宽为

\[
\Gamma_{\chi\to HH}^{\rm tree}
=4\,\frac{g_\chi^2m_\chi^3}{32\pi}
=\frac{g_\chi^2m_\chi^3}{8\pi}
=\frac{m_\chi^3}{8\pi\MP^2(6+1/\xi)}
=35.74\,{\rm GeV}
\quad(\text{用 }m_\chi=3.18917\times10^{13}{\rm GeV}).
\]

当前主稿 Eq. (348)–(364) 写的是
\(\mathcal L\supset -g_\chi\chi|D\tilde H|^2\)、顶点 \(ig_\chi p_1\!\cdot p_2\)、
振幅 \(g_\chi(m_\chi^2-2m_\phi^2)/2\)，总宽
\(g_\chi^2m_\chi^3/(32\pi)=8.94\) GeV。**它约小了一个因子 4。**

SymPy 检查（`audit_tree_normalization.py`）：
`1/2 exp(-2x/f)` 展开为 `1/2 - x/f`，
故 `x (dh)^2` 的系数为 `-1/f`；相对 `i gchi p1·p2` 的顶点因子为 `+2`。

## 2. 为什么之前的检查没有发现

- `FeynRules ComputeWidths` 与 FeynArts/FeynCalc 树振幅检查的是
  **已经写入模型的** \(-g_\chi\chi|DH|^2\)、`gchi=1/f`。它们确认模型自洽，
  但无法发现“把 \(e^{-2\varphi}\) 的系数 2 漏掉”这一层。
- 旧的 v3 公式 \(m_\chi^3/[8\pi\MP^2(6+1/\xi)]\sim40\) GeV
  （`archive/v3_before_tree_factor4/main.tex`）其实与
  \(e^{-2\varphi}\) 的线性项一致；当前“修正到 32π”的步骤把正确的
  归一化除掉了 4。旧式写作“rough estimate”，但没有因此失效。

## 3. 修正后的 benchmark

用当前 `scripts/chi_to_hh_check.py` 的同一套自洽算法（`N↔T` 表、
\(\lambda_0(N)\)、\(T\propto\sqrt{\Gamma}\)），把 \(\Gamma\) 乘 4：

| 量 | 当前 v3 | factor-4 修正 |
|---|---:|---:|
| \(\Gamma_{\chi\to HH}\) [GeV] | 8.9353398 | **35.2850416** |
| \(T_{\rm reh}\) [GeV] | \(2.521731\times10^9\) | **\(5.011163\times10^9\)** |
| \(N\) | 51.050421 | **51.277960** |
| \(\lambda_0\) | \(6.435715\times10^{-8}\) | **\(6.380820\times10^{-8}\)** |
| \(m_\chi\) [GeV] | \(3.189169\times10^{13}\) | **\(3.175538\times10^{13}\)** |
| \(n_s\) | 0.9623501 | **0.9625130** |
| \(r\) | 0.0040856 | **0.0040512** |
| \(g\) | \(4.492670\times10^{-8}\) | **\(3.204465\times10^{-8}\)** |
| \(m_\psi\) [GeV] | \(3.283558\times10^{10}\) | **\(2.342048\times10^{10}\)** |

如果固定当前 \(m_\chi\) 只改宽度，则是 \(35.741\) GeV、
\(T_{\rm reh}=5.043\times10^9\) GeV；上表是进一步自洽迭代后的结果。

自洽修正点恰好等于当前 `scripts/chi_to_hh_check.json` 中被标为
`superseded_factor4_point` 的数值（\(N=51.277960\)、\(T=5.011163e9\)、
\(\Gamma=35.285042\)）。这只是交叉对应，不是证明；证明是上面的
\(e^{-2\varphi}\) 展开。

## 4. 仍未解决 / 需要做的

- 这个因子 4 **不解释 NLO 的 −6.03**：NLO 的主导项仍与 gχ 成正比，
  41 图比值 \(M_1/M_0\) 在整体缩放 gχ 时不变。
- 它意味着旧 headline（\(T_{\rm reh},N,g,m_\psi,n_s,r,\lambda_0\)）、
  v3 gates、`chi_to_hh_check.json`、表格与图都必须按正确归一化重算。
  **16:00 已全部应用**：main.tex 的 headline、表格 benchmark 行、推导段
  Eq. (346)–(366)，及 7 个 scripts（chi_to_hh_check、rematch、v3_verify、
  verify_v3_claims、v3_regression、audit_repository_layout、README）已更新。
  重编译 59 页，三 gate exit 0，layout 19/0。
  （全局数字替换曾误伤 Table 1 的 N=51 网格行，已恢复其 r=0.00409、
  Hinf=1.61e13；旧 32π 点现在存在 `superseded_wrong_32pi_point`。）
- `wolfram/` 的圈图模型仍然设置 `gchi=1/f`；若只用于比较
  \(M_1/M_0\) 的比值，该整体因子不影响比值；若以后用于绝对 NLO 宽度，
  必须同时把模型系数改成 \(2/f\)（或等价地把所有结果乘 4）。
- 还需单独复核从同一共形因子导出的其他耦合（例如异常通道的
  \(\chi G^2\) 归一化）是否也有同样的因子 2。本轮只完成了
  \(\chi|DH|^2\) 这一条。

## 5. 结论

- 这是实打实的归一化错误，不是 NLO 不闭合的成因，但比 NLO 更直接影响
  论文的数值 benchmark。
- 没有证据表明诱导引力理论本身不正确；真正的不闭合仍是
  规范依赖的 1PI 子集 + 未指定的 dimension-5 coupling 的 UV matching。
- 建议下一步：先把树级因子 2 改对并重算所有 v3 数字/gates；再讨论
  NLO matching。不要用当前 \(T_{\rm reh}=2.52\times10^9\) GeV 投稿。
