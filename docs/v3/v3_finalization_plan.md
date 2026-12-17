# v3 一次性收尾计划与执行记录（2026-12-16）

## 0. 目标与边界

目标：把 `main_v3.tex` 从“摘要已改、正文混用两套基准”的状态，整理为
**内部一致、可复现、可追溯的 v3 工作定稿**；所有仍引用旧基准的数值必须
明确标成 original anomaly-channel reference，而不是当前主结果。

不把以下尚未完成的研究项目伪装成已完成：
- 完整 $\mathcal O(g^2)$ 规范/热场宽度；
- 新 $T_{\rm reh}$ 下重新积分整个模式方程；
- 含膨胀的严格 Floquet 与 3D lattice/backreaction；
- UV $U(1)_D$ 模型完整宇宙学；
- $V_c$ 的 $10^{110}$ 层级、Jordan-frame cutoff。

## 1. 数值基准：自洽固定点（已完成）

从
\[
N\to\lambda_0(N)\to m_\chi(N)\to \Gamma_{\chi\to HH}\to T_{\rm reh}\to N(T_{\rm reh})
\]
解固定点；`scripts/chi_to_hh_check.py` 5 次迭代收敛：

| quantity | final value |
|---|---:|
| $N$ | 51.277960 |
| $\lambda_0$ | $6.380820\times10^{-8}$ |
| $m_\chi$ | $3.175538\times10^{13}$ GeV |
| $\Gamma_{\chi\to HH}$ | 35.2850 GeV |
| $T_{\rm reh}$ | $5.011163\times10^9$ GeV |
| $H_{\rm inf}$ | $1.59961\times10^{13}$ GeV |
| $n_s$ | 0.962513 |
| $r$ | 0.004051 |
| $V_0$ | $4.5516\times10^{63}$ GeV$^4$ |
| $U^{1/4}$ | $8.2137\times10^{15}$ GeV |
| $g$ | $3.204465\times10^{-8}$ |
| $m_\psi$ | $2.342048\times10^{10}$ GeV |
| $m_\psi/H_{\rm inf}$ | $1.429124\times10^{-3}$ |
| isocurvature estimate | $6.04\times10^{-14}$ |

**发现并改正一个自洽性问题：** 之前用的 37.8 GeV / 5.19e9 / N=51.29 /
g=3.15e−8 / mψ=2.30e10 是用 $N=50$ 的 $m_\chi$ 的一次通过值，不是固定点。
已在推导 §20 记录，并已传播到 `main_v3.tex`、README、脚本 JSON。

## 2. 稿件修改（已完成）

- [x] Abstract / front matter：换到自洽固定点，保留全部 provisional 限定；
- [x] `Benchmark conventions (v3)` 与 §V 的 `Benchmark conventions` 段：
      旧 anomaly 基准被明确标成 reference；
- [x] §III Table 1：加入 $N=51.28$ 基准行，caption 标注；
- [x] §IV：Higgs 通道修订说明、Floquet 预警与收回、旧 anomaly 语气；
- [x] §V：Higgs 动能归一化、isocurvature 估计、暗物质匹配；
- [x] §V Table 2：讨论后加入直接重匹配的“Revised benchmark point”，
      并说明 table entries 是 transition-only baseline、1.48 因子不适用；
- [x] §IX/§X：统一图景、可检验性中的旧 g/mψ 总结值 → 新固定点；
- [x] Conclusions：全部汇总条目 → 新固定点；
- [x] Appendix D0：旧 $T_{\rm reh}=2.1e8$ 标成 original anomaly reference，
      并加入 Higgs 温度匹配点；
- [x] 其余旧 $g$ 所在详细推导：保留为旧基准（§V 开头与首页约定覆盖），
      不再称 primary/fiducial；
- [x] `main_v3.tex` 两次 pdflatex 编译通过，58 页、无 undefined/重复标签。

## 3. 溯源与文档（已完成）

- [x] `scripts/chi_to_hh_check.py`：改为固定点迭代，输出新 JSON；
- [x] `scripts/rematch_after_higgs.py`：读取自洽 $T_{\rm reh}$；
- [x] `scripts/v3_verify.py`：从 `chi_to_hh_check.json` 读 $T,m_\chi$，
      断言摘要新值；`v3_benchmark.json` / `v3_verification_report.md` 更新；
- [x] 根 README 的 V3 section：headline、claim→source map、旧的一次通过值
      的“已 superseded”说明；
- [x] `review_workspace/revision_derivations_2026-12-16.md` §20：自洽固定点推导；
- [x] `review_workspace/revised_benchmark_v3.md` 与 `v2_closure_status.md` 顶部
      已加“旧值被固定点取代”的注；
- [x] `review_workspace/main_v3_current.diff` 刷新。

## 4. 验证命令（全绿）

```powershell
python scripts\chi_to_hh_check.py
python scripts\rematch_after_higgs.py
python scripts\v3_verify.py
python scripts\audit_readme_numbers.py
pdflatex -interaction=nonstopmode -halt-on-error main_v3.tex
pdflatex -interaction=nonstopmode -halt-on-error main_v3.tex
```

根 `verify_numerics.py`/`consistency_checks.py`/`audit_tex_numbers.py`/
`audit_provenance.py` 仍只审计 `main.tex`，保持原 152/0、93/0、0 untraced；
不能作为 v3 的完整认证。

## 5. 仍需新计算（不伪装成“已改完”）

1. 完整 $\mathcal O(g^2)$ gauge/thermal width 和 off-equilibrium 处理；
2. 新 $T_{\rm reh}$ 下完整模式方程积分的真正重跑（后续已实际重跑
   `psi_mode_oscillating.py`，其 JSON 除 `runtime_s` 外完全不变；
   T 在该代码中只进入线性稀释因子，见 `v3_remaining_plan.md` P0-3）；
3. 含膨胀 Floquet 收敛 / 3D lattice/backreaction；
4. UV $U(1)_D$ 模型完整宇宙学（$Z'$, $\sigma$ 相变、kinetic mixing）；
5. $V_c$ 层级、Jordan-frame cutoff；
6. 旧 `verify_numerics.py` 的 152 claims 尚未登记成 v3 的新 claims 表；
   目前只有 `v3_verify.py` 的摘要断言与 README 来源表。
