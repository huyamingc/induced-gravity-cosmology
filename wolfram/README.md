# Wolfram / FeynRules / FeynArts / FeynCalc work area

This top-level directory contains the one-loop `chi -> HH` investigation.
It is kept separate from `scripts/`, which contains the paper's Python
numerical verification pipeline. The files here are **not** part of the EPJC
submission package.

**当前科学状态（2026-12-17 20:20）**

- 树级宽度归一化已由旧 32π 改为正确的 8π（`ΓχHH=35.285 GeV`），
  已通过 `scripts/v3_verify.py` 等 gate 检查（详见
  [`results/tree_normalization_audit_2026_12_17.md`](results/tree_normalization_audit_2026_12_17.md)）。
- **旧归一化警告（2026-12-17 补记）**：主 41 图模型 `chiSM.fr` / `SMchi_FA.pars`
  仍使用修正前的 `-gchi chi |DH|^2`、`gchi=1/(M_P sqrt(6+1/xi))`；论文与树级
  基准的正确算符是 `-2*gchi chi |DH|^2`。因此这些圈图振幅**只能用于比值**
  （如有限部分、极点/μ 斜率等诊断），不能引用绝对 NLO 归一化；绝对宽度须先把
  模型重新生成为 `2*gchi`。只有 trial `chiSM_ff.fr` 的 `Lchi` 系数是 `2*gchi`。
- **一圈 O(g²) on-shell 宽度尚未闭合**，没有任何 NLO 数字进入 headline。
  41 图 1PI 以及 257 图 trial模型的有限部分仍是 Feynman 规范诊断；没有
  完整 LSZ/反项或一般 Rξ 的独立验证。
- Sudakov：41 图的 Re(M1/M0) 含大的 ln²(mχ/mW) 项；对全部跨 doublet
  实辐射通道的 eikonal 求和与虚系数在 1–2% 内相反，inclusive 总宽度
  中该双对数相消（仅 leading-log 验证）。
- 单对数 RG：41 图 pole/μ 斜率与 2P 一致到 0.028%，
  P/M0≈−2.6966e−3≈−1.013 g₂²/16π²；这只是 Feynman 规范子集值，
  不是已证明的 gauge-invariant 反常维度。
- 纯 EFT scheme：`gχ(μ)` 与 χff 系数用 MSbar，外场/质量 on-shell，
  μ0=mχ，gχ(μ0) 为输入；有限 matching 必须由 UV 完成。见
  [`results/eft_scheme_rg_2026_12_17.md`](results/eft_scheme_rg_2026_12_17.md)。
- 原圈图模型缺 χff 诱导耦合；trial `chiSM_ff` 模型有 143 个顶点、
  505 张总图、257 张 noWF 图；修正评估顺序 bug 后，新增费米子圈对
  2Re 的相对贡献约 −1.3e−12，可忽略。
- 首次 Rξ 尝试：41 图在 ξ=2 时比 ξ=1 大约 12 个量级（2Re 由 −12.065
  变 −3.30e5），说明无完整反项时该 1PI 子集不具规范不变性；完整的
  Rξ/LSZ 检查仍未完成。

主要入口：
[`wolfram_install_status.md`](wolfram_install_status.md)、
[`results/chi_to_hh_one_loop_status.json`](results/chi_to_hh_one_loop_status.json)、
[`results/nlo_rg_scheme_progress_2026_12_17.md`](results/nlo_rg_scheme_progress_2026_12_17.md)、
[`results/eft_scheme_rg_2026_12_17.md`](results/eft_scheme_rg_2026_12_17.md)、
[`results/sudakov_mscan_audit_2026_12_17.md`](results/sudakov_mscan_audit_2026_12_17.md)、
[`results/inclusive_sudakov_argument_2026_12_17.md`](results/inclusive_sudakov_argument_2026_12_17.md)。
更早的诊断： [unclosed_followup_1](results/unclosed_followup_2026_12_17.md)、
[unclosed_followup_2](results/unclosed_followup_2_2026_12_17.md)。
全仓库的跨会话交接见顶层 [`../SESSION_HANDOFF.md`](../SESSION_HANDOFF.md)。

## 目录

| 路径 | 内容 |
|---|---|
| `models/` | 协变 `chiSM.fr`、`chiSM_unitary.fr` 以及 FeynRules 导出的 `SMchi_FA.*`、`SMchiU_FA.*`；另含 trial 模型 `chiSM_ff.fr`（加线性 χ-Yukawa）和 `SMchiFF_FA.*`。均使用 `DC[Phibar] DC[Phi]` |
| `scripts/` | Wolfram Language 生成/约化/评估脚本及其 Python 驱动；包括模型构建、FeynArts 生成、FeynCalc TID、unitary/H 自能/混合检查及调试脚本 |
| `results/` | 当前协变模型的约化 `.wl`、图统计、tree amplitude check 与一圈状态 JSON |
| `logs/` | 当前协变模型计算日志；旧日志在 `archive/pre_covariant/logs/` |
| `setup/` | FeynCalc/Wolfram Engine 安装、LoopTools 准备、迁移脚本与安装截图 |
| `vendor/looptools/` | 本地 LoopTools 2.16 可执行文件及其运行库（约 12.6 MB） |
| `vendor/installers/` | FeynCalc/FeynRules/FeynArts 的安装包（历史安装用，不是当前运行必需） |
| `archive/pre_covariant/` | 协变导数修正前的脚本/日志/旧双分量模型；不能作为物理结果 |
| `archive/partial_derivative_invalid/` | 漏掉 `DC` 的整套旧结果（约 101 个文件） |
| `archive/debug_outputs/` | 早期 FeynCalc/FeynArts 失败的原始 stdout（其中 `test_fc_fa_out2.txt` 约 408 MB，仅作故障记录；不是结果） |

旧 `review_workspace/` 已于 2026-12-17 清理：8 个关键 v3 文档移入
`../docs/v3/`（索引 `../docs/README.md`），其余旧过程脚本/日志/页面图已删除。
本目录的当前计算文件均在 `wolfram/` 内。

## 当前有效模型的图数

| 模型 | vertices | 拓扑块 | 粒子级一圈图 | noWF / 1PI candidate |
|---|---:|---:|---:|---:|
| Feynman 规范 `models/SMchi_FA.mod` | 130 | 13 | 208 | 41 |
| unitary 规范 `models/SMchiU_FA.mod` | 38 | 13 | 130 | 12 |
| trial χff 模型 `models/SMchiFF_FA.mod` | 143 | 13 | 505 | 257 |

trial `SMchiFF_FA` 在 `SMchi_FA` 基础上把 `Lchi` 系数设为 `2*gchi`，并加入
`-gchi*chi*LYukawa`（Yukawa 的 linear (1−gχχ) 近似）。它的 257 张 noWF 图
尚未做完整的 1PI 桥检测；`1PI candidate` 是 noWF 计数。已有 `wolfram/scripts/eval_ff_nowf.wl`
等评估链路；数值结果见 `scripts/eval_ff_nowf_summary.py/.json`（在仓库根 scripts）。

注意：`FeynArts` 的安装目录副本位于
`C:/Users/64687/AppData/Roaming/WolframEngine/Applications/FeynCalc/FeynArts/Models/`，
本仓库的 `models/*.mod/.gen/.pars` 是未 patch 的生成原件；每次重新导出后需
复制并运行 `scripts/patch_smchi_feynarts.wl`（FAPatch）再使用。

## 环境与运行

脚本中保留了作者机器的绝对路径前缀
`D:/work/papers/llun/wolfram/...`。在别的机器上运行时需改这些前缀，或把
仓库放在相同路径。LoopTools 运行前需要把它和 Wolfram 的
`ml64i4.dll` 所在目录加入 `PATH`：

```powershell
$env:PATH='D:/work/papers/llun/wolfram/vendor/looptools;D:/work/papers/llun/wolfram/vendor/looptools/usr/bin;C:/Program Files/Wolfram Research/Wolfram Engine/14.3/SystemFiles/Libraries/Windows-x86-64;'+$env:PATH
```

最小冒烟检查（在仓库根目录）：

```powershell
wolframscript.exe -file wolfram/scripts/test_fc_tree.wl
wolframscript.exe -file wolfram/scripts/test_looptools.wl
```

都成功时会打印 `FCT DONE` / `LT DONE`（退出码可能因 Wolfram 退出时的
license 提示为非零；判断以日志里的 `DONE` 与输出为准）。

## 当前协变模型的主要文件链

1. 模型源：`scripts/build_chimodel.py`, `scripts/build_unitary_model.py`,
   `scripts/write_feynarts_model.wl`, `scripts/write_unitary_feynarts.wl`,
   `scripts/patch_smchi_feynarts.wl`。
2. 图生成与分类：`scripts/analyze_smchi_diagrams.wl`,
   `scripts/parse_fa_diagrams.py`, `scripts/count_diagrams_excl_wf.wl`,
   `scripts/count_unitary_diagrams.wl`；
   当前结果：`results/smchi_diagrams_summary.txt`。
3. Feynman-gauge 1PI 顶点：`scripts/convert_all_loops.wl`,
   `scripts/convert_1pi_41.wl`, `scripts/reduce_1pi_41.wl`,
   `scripts/eval_vertex41_muscan.wl`, `scripts/eval_per_amp41.wl`；
   当前约化结果：`results/fc_lo_41_1pi_reduced.wl`。
4. unitary 规范交叉检查：`scripts/convert_unitary_1pi_cov.wl`,
   `scripts/reduce_unitary_1pi_cov.wl`, `scripts/unitary_finite_series.wl`,
   `scripts/eval_unitary_finite_symbolic.wl`。
   unitary 结果与 Feynman-gauge 1PI 部分不一致，不能用于最终物理结论。
5. H–G0 混合自能：`scripts/count_feyn_mixing.wl`,
   `scripts/convert_reduce_feyn_mixing.wl`, `scripts/eval_feyn_mixing_deriv.wl`；
   结果恒为零（CP 选择）。
6. 一圈 on-shell 反项自动生成尝试：
   `scripts/test_feynrules_onshell.wl` / `logs/test_feynrules_onshell.log`；
   运行十余分钟未完成，没有可用于 NLO 的反项拉氏量。

## 2026-12-17 晚新增的 NLO 审计文件链

7. 树级归一化：`../scripts/audit_tree_normalization.py` →
   `results/tree_normalization_audit_2026_12_17.md`；正式数值来自
   `../scripts/chi_to_hh_check.py` / `rematch_after_higgs.py`。
8. Sudakov m 扫描：`scripts/eval_vertex41_mscan.wl`（再后面有
   `eval_g0g0_mscan.wl`, `eval_gpgn_mscan.wl`）；结果
   `results/sudakov_mscan_audit_2026_12_17.md`。
9. inclusive eikonal：`scripts/gen_all_real_channels.wl`（生成
   `results/tree_*_conv.wl`）、`../scripts/inclusive_eikonal_sum.py`；
   讨论 `results/inclusive_sudakov_argument_2026_12_17.md`。
10. 单对数 RG：`scripts/eval_vertex41_muscan.wl`、
    `../scripts/single_log_rg_check.py`；H 自能
    `results/se_h_cov_reduced.wl` + `logs/se_h_cov_deriv.log`。
11. trial χff 模型：`scripts/build_chimodel_ff.py`、
    `scripts/write_feynarts_model_ff.wl`、`scripts/convert_ff_nowf.wl`、
    `scripts/reduce_ff_nowf.wl`、`scripts/eval_ff_nowf.wl`；结果
    `results/fc_ff_top{1..4}_reduced.wl`、`../scripts/eval_ff_nowf_summary.py`。
    错误日志：`logs/eval_ff_nowf_wrong_order.log`（仅审计，不能引用数值）。
12. Rξ 尝试：`scripts/probe_xi_vertex.wl`、`scripts/convert_xi2_41.wl`、
    `scripts/reduce_xi2_41.wl`、`scripts/eval_xi2_41.wl`；结果
    `../scripts/xi_gauge_compare.py` → `../scripts/xi_gauge_compare.json`。

完整状态与待办：`results/nlo_rg_scheme_progress_2026_12_17.md`、
`results/eft_scheme_rg_2026_12_17.md`，以及顶层
`../SUBMISSION_CHECKLIST.md`。

## 追溯

- 顶层 `README.md` 的 “Main manuscript (v3)” 是论文当前主稿和审计入口。
- `wolfram_install_status.md` 是逐轮工作日志（含日期、命令、数值和已撤下结论）。
- `results/chi_to_hh_one_loop_status.json` 是机器可读状态。
- `archive/partial_derivative_invalid/` 保存了已知错误路线，仅供审计，不可复用。
