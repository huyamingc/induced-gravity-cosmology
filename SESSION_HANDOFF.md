# 新会话续推导交接（2026-12-17）

> **最新状态（2026-12-17 夜间，派生数字修复 + 物理陈述收紧）**：
> 主稿仍为树级 benchmark，且 headline 未因本轮文字修订改变。
> 当前 `main.tex` 59 页，SHA-256
> `91c96dc1b169585db4220362ac80308522c77ac4201e59852f97032898ec6dd7`；
> `main.pdf` SHA-256
> `61b094687752260789571d7da584d841990cc17451ff0605691903450b0f933b`；
> `submission/EPJC_v3_source_2026-12-17.zip` SHA-256
> `b7fb0ec034bd9e9f959cbb252274e17307931dcdacf1306d24f1862e8c176c25`。
> 活跃门控：`v3_verify.py` exit 0、`verify_v3_claims.py` 14/0、
> `v3_regression.py` exit 0、`audit_v3_prose.py` 60/0、
> `audit_tex_numbers.py` exit 0、`audit_repository_layout.py` 19/0；
> `pdflatex` 两遍 exit 0、0 overfull box、0 undefined reference。
> 第一轮修复提交为 `dd24282`（已推送 `origin/main`）。这轮又删除了引力子通道
> 的 \(R^2\) 结构对比、明确 tadpole 系数的 \(\mu\) 依赖、用 \(<10^{-59}\)
> 的显式预算替换 \(10^{-10}\)、把短 Floquet 扫描写成不能排除共振，
> 并校正 \(\lambda_{\rm self}\)、anomaly 宽度的归一化/温度口径。本轮提交为
> `2b1e6e1`（已推送 `origin/main`）。最终补查提交为 `194e56b`（已推送）。这一轮又修正
> \(\rho_\psi(a_{\rm end})=1.91\times10^{44}\) GeV⁴ 与两处比值
> \(1.22\times10^{-19}\)，将附录 D 引用改为 `\ref{app:D}`+段号，
> 并把 \(T=10^9\) GeV 的热化检查标明为参考点。最后一处量级收口：
> L713 的稳定凝聚体过闭合倍数由 \(10^{18}\) 改为 \(10^{19}\)（对暗物质预算
> 实为 \(8.61\times10^{18}\)），并新增两条回归检查。修复提交为
> `f790e0c`（已推送 `origin/main`）。详见 README 的
> "Prose consistency repair"、`scripts/audit_v3_prose.py` 与
> `scripts/v3_prose_audit_report.md`。
> 下列按日期排列的历史记录保留当时状态，具体旧数字以本段和当前 README 为准。

> **2026-12-17 16:00 已修正**：主稿树级 χ→HH 归一化由
> `L ⊃ -gχ χ|DH|²` 改为正确的 `L ⊃ -2gχ χ|DH|²`
> （`Ω^{-2}=e^{-2χ/f}=1-2χ/f+…`，`gχ=1/(M√(6+1/ξ))`），总宽由
> `gχ²mχ³/(32π)=8.94 GeV` 改成 `gχ²mχ³/(8π)=35.3 GeV`；headline 已变为
> `T_reh=5.011e9, N=51.278, g=3.204e-8, mψ=2.342e10`。
> main.tex、v3 gates、README、scripts 已同步（见本文 §9）。
> 推导与自洽数见 `wolfram/results/tree_normalization_audit_2026_12_17.md`；
> 复现 `scripts/audit_tree_normalization.py`。该因子不改变 NLO 的
> M1/M0 比值（整体缩放 gχ）；wolfram 圈图模型里的 gchi 仍为旧
> 1/f 数值，只可用于比值，绝对 NLO 须改成 2/f。

本文件压缩记录了当前会话必要的物理结论、文件位置、已验证/失效的内容和下一步。
新会话请先读本文件、[README.md](README.md) 以及
[wolfram/README.md](wolfram/README.md) / [wolfram/wolfram_install_status.md](wolfram/wolfram_install_status.md)。

## 1. 用户约束与当前稿件

- 工作目录：`D:\work\papers\llun`。用户使用简体中文；所有 reasoning、计划、说明、总结也用简体中文。
- 用户明确**不要使用 `paper-reviewer` 技能**；所有推导、修改、审计均为人工/脚本完成。
- 2026-12-17 用户要求：
  1. 把 Wolfram/一圈相关文件从 `review_workspace/` 规整到根目录下对应目录；
  2. 冻结原始版本，并把 v3 作为当前主体；
  3. 在 README / 审计文件中记录有用路径；
  4. 把必要聊天内容写入本交接文件。
- **当前主稿**：根目录 `main.tex` / `main.pdf`（v3，59 页），
  SHA-256 `91c96dc1b169585db4220362ac80308522c77ac4201e59852f97032898ec6dd7`（tex）。
  当前 PDF 哈希 `61b094687752260789571d7da584d841990cc17451ff0605691903450b0f933b`。
  （19:55 按选项 B 加入 hybrid EFT scheme：gχ 与 χff 用 MSbar、外场/质量
  on-shell、μ0=mχ、gχ(μ0) 为输入；RG 方程、UV matching 限制；仍 59 页，
  gates 全过。）
  （18:15 给 Sudakov LL 段加了 "in the simplified model L_SM−gχχ|DH|²"
  的限定，因为发现圈图模型缺少 χff 等诱导耦合；重编译 59 页，gates 全过。）
  （2026-12-17 17:20 又修正正文残留的旧 T_reh 比值：`2.5e9`→`5.01e9`，
  `7.9e-5`→`1.58e-4`；重编译 59 页，gates 仍全过。这是全局数字替换漏掉的一处。）
  （17:35 在 main.tex 的 NLO caveat 段加入一小段 Sudakov LL 结论：1PI 的
  ln²(mχ/mW) 在 inclusive 宽度中与软实辐射 eikonal 求和相消；gates 全过，
  仍 59 页。哈希已更新。）
  （2026-12-17 15:40 改了 4 处 `O(g^2)`→`O(g_2^2/16π^2)`/one-loop electroweak
  和 UV matching 说明；16:00 又按下方 §9 把树级归一化从 32π 改回 8π，
  headline 全量替换并重算 gates：`v3_verify.py` exit 0、
  `verify_v3_claims.py` 14 claims/0 failures、`v3_regression.py` exit 0、
  layout 19/0、`pdflatex` 两次 exit 0、59 页。）
- **冻结原始 v1**：`archive/original_v1/main.tex`，SHA-256
  `4e246f44231b23c924090fbc8acef8af73015ef896b6f2fd84e2a1ef895aec2b`；
  `archive/original_v1/main.pdf`，SHA
  `e677152a2d1b481f10fdac86a87bf5e57ea5715df42bdd623e099d32325144c5`。
  含 `SHA256SUMS.txt` 与说明；不要改它。提升前的 v3 副本在 `archive/v3_promotion/`。
- v3 提升前 `main_v3.tex` 的正文只替换了顶部版本注释和 README 指向；当前 v3 主稿保留
  “v3” 名称作为版本标签，正文详细旧数字仍明确标作 legacy reference。
- 目标状态：截至本文件写入，`get_goal` 记录 goal
  `goal-222bb965-133c-4239-8629-d576c921a7f9` 已标记 **complete**（物理上 O(g²)
  未闭合，但按“明确标注限制”的验收口径已结项）。新会话如继续做一圈，请把它当成新任务，不要
  伪称已有完整 NLO 结果。

## 2. 树级结果（当前论文 headline，2026-12-17 夜间核对）

拉氏量中的算符是
\[
 -2g_\chi\chi\,|D_\mu H|^2,\qquad g_\chi=\frac{1}{M_{\rm Pl}\sqrt{6+1/\xi}},
\]
来自 \(\Omega^{-2}=e^{-2\chi/f}=1-2\chi/f+\cdots\)。正确树级总宽
（四个实分量，每个带 \(1/2\) 全同粒子因子）为
\[
 \Gamma_{\chi\to HH}^{\rm tree}
 =\frac{g_\chi^2m_\chi^3}{8\pi}
 =35.285041617773686\ {\rm GeV}.
\]
每个实分量的 on-shell 振幅是 \(g_\chi(m_\chi^2-2m_H^2)\)。FeynRules
`ComputeWidths` 与 FeynArts/FeynCalc 树振幅均已独立确认。当前树级固定点：

- `T_reh=5.011162889631627e9 GeV`，`N=51.27796022815103`
- `lambda0=6.380820230915686e-8`，`m_chi=3.1755384867546695e13 GeV`
- `ns=0.9625146824222156`，`r=0.004050683236583261`
- `H_inf=1.599540724639136e13 GeV`，`V0=4.5510309541288304e63 GeV^4`
- `g=3.2044653623604e-8`，`m_psi=2.3420475993883453e10 GeV`
- `m_psi/H_inf=1.4642000439949552e-3`（基准 \(H_{\rm inf}\)）；
  `n_psi/H_inf^3=1.987992525405234e-6`（同用基准 \(H_{\rm inf}\)）；
  isocurvature est. `6.04031e-14`。

这些值在 `scripts/chi_to_hh_check.json`、`scripts/rematch_after_higgs.json`、
`scripts/v3_benchmark.json`；旧因子四结果只保留在 `superseded_*` 字段。
2026-12-17 新协变模型 `test_fc_tree.wl` 重跑仍给出
`I*gc16*Pair[k1,k2]` 且 `gc16 -> gchi`，树级不变。

## 3. 一圈计算：当前真实状态与不能用的旧数字

**结论：O(g²) on-shell 宽度尚未闭合，不能更新固定点或正文。** 关键教训是模型/规范检查。

### 3.1 曾用漏协变导数的错误模型，全部数字作废

早期 `chiSM.fr` 里用
`gchi chi del[Phibar] del[Phi]`（普通偏导数），漏了 χ–W/Z 耦合，导致模型非规范不变。
它生成过 162 张图 / 11 张 Feynman 1PI、3 张 unitary 1PI，并给出过
`δΓ/Γ=-11.3`、unitary 顶点 `-2.78%`、H 外腿 `-1.81%`、临时合计 `-4.54%` 等数值；
**这些全部撤回，不能引用**。归档在
`wolfram/archive/partial_derivative_invalid/` 和
`wolfram/archive/pre_covariant/`，另见旧 `*_partialD_invalid.*` 文件。

### 3.2 正确的协变模型

`wolfram/models/chiSM.fr` 已改为
`... - gchi chi DC[Phibar[ii],mu] DC[Phi[ii],mu];`（详见 `wolfram/models/chiSM.fr`），
并重新导出 `wolfram/models/SMchi_FA.mod/.gen/.pars`（130 vertices）与
`SMchiU_FA.*`（38 vertices）。2026-12-17 13:24 之后的文件才属于此版本。

图数（协变）：
- Feynman 规范：`CreateTopologies[1,1->2]` 13 个拓扑块、**208 张粒子级图**；
  `ExcludeTopologies->{WFCorrections}` 是 4 块、**41 张 1PI 三顶点图**；
  剩余 **167 张**是 WFCorrection/可约/蝌蚪类，不能直接当完整 S 矩阵。
- unitary 规范：130 张一圈图，12 张 1PI 顶点图（4 块）。
- 树级模型修正后 χ 自能 8 张；H-H 自能仍 44 张；H→G0 混合 31 张（约化总和恒零，CP 选择）。

### 3.3 已算的协变部分结果（不是最终宽度）

- Feynman-gauge 41 张 1PI 顶点图在 μ=mχ、仅 MSbar 极点扣除后的有限部分：
  `M1 = -6.048261805974819e7 - 5.1052436166577715e8 i GeV`，
  `M1/M0 = -6.032568216044932 + 0.7146877734490702 i`，
  `2 Re = -12.065136432089864`。逐图最大仅 `O(1e8)`，数值没有灾难性抵消。
  但这只是规范依赖的 1PI 部分，**不是物理宽度修正**；不应因此声称 Sudakov 破坏。
- unitary 12 图严格取 ξ_Z,ξ_W→∞ 后（symbolic limit，FAD 转换、TID、50 位符号 ε 展开）
  有限部分在 μ=mχ 为
  `M1 ≈ -4.2256696319e12 + 7.6336935896e12 i GeV`（稳定在 50 位算术）。
  与 Feynman 1PI 部分相差多个量级；说明剩余 WFCorrection/counterterm/on-shell 反项
  或 unitary-gauge 固定处理还未妥善闭合，**不能作为物理结果**。
- H→G0 混合 31 图约化后逐项成对抵消，总和及导数恒零；不能解释大规范依赖。
- FeynRules `OnShellRenormalization[Ltot]` 自动反项尝试（默认 FlavorMixing=True）在
  `with the fields` 的 ComplexExpand/Refine 阶段单核运行 >10 分钟、CPU >470s 仍未完成，
  已停止；仅留下 `wolfram/scripts/test_feynrules_onshell.wl` 与日志。未生成反项拉氏量。

因此目前没有可靠的可发表 NLO 数值。任何继续必须完成：

1. 处理 167 张 WFCorrection/counterterm 图（或完整一致 on-shell 重整化）；
2. 外腿 H/χ 场强、H–Goldstone/χ 混合、质量/VEV/耦合反项；
3. gχ 的 UV/on-shell 方案定义与 IR-safe/inclusive 处理；确认规范不变性；
4. 通过后方可更新固定点/正文。不要用 41 图或 unitary 12 图的单纯求和。

状态文件：
- `wolfram/results/chi_to_hh_one_loop_status.json`（机器可读，当前 status 明确指出未完成）
- `wolfram/wolfram_install_status.md`（逐轮详细日志与作废说明）

## 4. 文件布局（本次整理后）

根目录：
- `main.tex`, `main.pdf` — 当前 v3 主稿和 PDF；`main.tex` 约195000 B，59 页。
- `archive/original_v1/` — 冻结 v1 + `README.md` + `SHA256SUMS.txt`。
- `archive/v3_promotion/` — 提升前 v3 的 tex/pdf + 说明。
- `wolfram/` — **Wolfram 一圈工作区（新目录，不是通用 scripts/）**。
- `scripts/` — 论文 Python 验证流水线；v3 活跃门控在此，另有 `audit_repository_layout.py`。
- `docs/v3/` — 从旧 `review_workspace/` 精选保留的 v3 推导/审计文档（索引见 `docs/README.md`）；其余旧过程文件已删除。不是 Wolfram 当前工作区。
- `SESSION_HANDOFF.md` — 本文件。
- `README.md` — 主稿状态与项目地图（开头有 2026-12-17 版本说明）。

`wolfram/` 内容：
- `models/`：`chiSM.fr`, `chiSM_unitary.fr`, `SMchi_FA.*`, `SMchiU_FA.*`。
- `scripts/`：所有迁移后的 `.wl` 生成/约化/评估脚本与 Python 驱动（含调试/旧测试；新脚本放这里）。
- `results/`：协变当前约化结果、树振幅检查、图统计、`chi_to_hh_one_loop_status.json`。
- `logs/`：协变当前日志；`wolfram/archive/pre_covariant/` 有 13:24 前的旧日志/结果/脚本。
- `setup/`：FeynCalc/Wolfram/LoopTools 安装辅助、截图、迁移脚本。
- `vendor/looptools/`：本地 LoopTools 2.16 + cygwin dll + usr 库（原 review_workspace/looptools 已迁移）。
- `vendor/installers/`：安装包 zips/tars。
- `archive/partial_derivative_invalid/` / `archive/pre_covariant/` / `archive/debug_outputs/`：历史不可用/失败输出；
  `debug_outputs` 中两个巨型 stdout 约 470MB，仅用于失败记录，不应作为计算结果。

### 重要路径/运行

脚本内保留作者机器绝对路径 `D:/work/papers/llun/wolfram/...`；
在别处运行要改前缀或把仓库放同路径。运行 LoopTools 前：

```powershell
$env:PATH='D:/work/papers/llun/wolfram/vendor/looptools;D:/work/papers/llun/wolfram/vendor/looptools/usr/bin;C:/Program Files/Wolfram Research/Wolfram Engine/14.3/SystemFiles/Libraries/Windows-x86-64;'+$env:PATH
```

Wolfram Engine 14.3 已激活，FeynRules 安装在
`C:/Users/64687/AppData/Roaming/WolframEngine/Applications/FeynRules/`，
FeynCalc 9.3.1 / FeynArts 3.11 在其中；本地 FeynRules.m 和 FAPatch 已做
`Unprotect[Commutator, MatrixSymbol]`/自动 patch 修复（详见
`wolfram/wolfram_install_status.md`：此前记录在 review_workspace，现已迁移）。
本会话曾从新路径运行 `test_fc_tree.wl` 与 `test_looptools.wl` 冒烟通过：
日志在 `wolfram/logs/test_fc_tree_after_layout.log` / `test_looptools_after_layout.log`。

FAPatch 工作流：导出新 `.mod/.gen/.pars` 后复制到
`C:/Users/64687/AppData/Roaming/WolframEngine/Applications/FeynCalc/FeynArts/Models/`，
运行 `wolfram/scripts/patch_smchi_feynarts.wl`（`FAPatch[PatchModelsOnly->True]`），再作 CreateFeynAmp；
未 patch 原件在 `wolfram/models`。

### 当前可复现入口（2026-12-17）

```powershell
python scripts\v3_verify.py
python scripts\verify_v3_claims.py
python scripts\v3_regression.py
python scripts\audit_repository_layout.py
pdflatex -interaction=nonstopmode -halt-on-error main.tex   # x2
```

- v3 门控：`v3_verify` exit0；`verify_v3_claims` 14 claims/0 failures；`v3_regression` exit0。
- 布局审计：`audit_repository_layout.py` 18 checks/0 failures；
  `scripts/repository_layout_report.{json,md}`。
- `main.log` 显示 59 pages，未定义引用为空；有一个既有 Overfull hbox（28.56888pt at line 791）。
- 旧的 `run_all.py`/152-claim 审计是为冻结 v1 写的历史流水线，不应作为当前 v3 门控；
  README 已在 Numerical scripts 前注明。2026-12-17 清理后，旧 `review_workspace/`
  的 8 个 v3 文档移入 `docs/v3/`，其余旧过程文件已删除。

## 5. 可用/不可用数字速查

| 项目 | 数值 | 状态 |
|---|---:|---|
| Γ_tree χ→HH | 8.935339833961205 GeV | 当前论文采用，已复核 |
| T_reh | 2.5217309000826063e9 GeV | 当前树级基准 |
| N | 51.050420523798216 | 当前树级基准 |
| g | 4.492670316752629e-8 | 同 |
| m_psi | 3.2835579544049942e10 GeV | 同 |
| 41 图 Feynman 顶点 2Re(M1/M0) | -12.0651364 | 仅中间/规范依赖，不可发表 |
| 12 图 unitary 顶点（μ=mχ） | ~ -4.2257e12 + 7.6337e12 i GeV | 与 Feynman 部分不一致，诊断用，不可发表 |
| 旧 partialD Feynman -11.3 / unitary -2.78% / total -4.54% | — | 全部作废，已归档 |
| 自动 on-shell 反项 | 无输出 | 运行超时停止 |

## 6. 新会话建议

1. 先读 `README.md` 版本说明、`wolfram/README.md`、`wolfram/results/chi_to_hh_one_loop_status.json`。
2. 若要继续一圈：从协变模型和 41 张 1PI/Feynman 结果出发；不要使用 `archive/pre_covariant` 或 `partial_derivative_invalid`。
3. 下一步核心不是再算单图，而是**完整 on-shell 组合**：167 张 WFCorrection/反项、场强/质量/耦合 renorm、gχ 方案、规范不变性检查。可尝试 FeynRules 自动反项时用 `FlavorMixing->False` 或分块，或手工以 2点自能定义 Z 并生成 counterterm vertices；但需记录每步且不要输出未验证 NLO 到正文。
4. 若只继续论文主稿：用根 `main.tex`（v3），冻结 v1 只在 `archive/original_v1`；更新数字须重跑 v3 gates + layout audit + 重新编译。

## 7. 2026-12-17 14:30 补充：未闭合材料的二次诊断（新）

本轮没有闭合 NLO，也没有改 `main.tex` / 树级 headline。新增的可复现材料见
`wolfram/results/unclosed_followup_2026_12_17.md`、
`unclosed_consistency_audit.json`、`channel_universality_audit.json`。

- “41 张 1PI”经多重图桥检测确认成立（1 三角块 26 + 3 个 bubble 顶点块
  5+5+5）；不要误记为分类错误。
- 41 图的 `2Re(M1/M0)=-12.065` 是有限常数：μ 扫描实部不变，虚部变化
  2.6%；`dIm/dlnμ` 与 `2×UV pole` 在 0.03% 内一致。
- unitary 12 图单图 |finite| 最大 5.83e28 GeV，总和 8.7e12 GeV，
  10^15 级相消；日志中逐图 double 求和只到 1e13 舍入噪声。其数值不能用作
  物理结果；“50 位稳定”只是算法可复现。
- 本轮新算：Feynman 规范、只取 1PI、MSbar 极点扣除、μ=mχ 下，
  `chi->hh` 41 图 `2Re=-12.0651`；`chi->G0G0` 25 图 `=-12.0495`；
  `chi->G+G-` 70 图 `=-13.2340`。G+G− 与 hh 差约 10%；按树级相空间
  权重 (1/2:1/2:1) 加权为 `-12.6457`，与单用 hh 差 4.8%。
  因此“四个实分量共用同一个 NLO 因子”在 1PI 层面不成立；NLO 需
  inclusive 处理 hh、G0G0、G+G−（等价于 hh、ZZ_L、WW_L）。这些数
  仍是规范依赖部分和，不能用于更新固定点。
- 完整 208 图转换在拓扑块 8–12 有 54 个
  `SumOver[Index[Colour,4],3]`（日志先显式报块 8/9/10，其后被
  General::stop 抑制），被 `DropSumOver->True` 丢弃。G+G− 中
  同样的 12 项显式替换成 3 后逐图结果不变（这些费米子圈约化为 0），但
  已有 `fc_lo_top8..*_sub.wl` 在闭合前必须重查/重转，避免漏 N_c。
- 附带：协变模型 44 图 H 自能导数（仅 1PI/MSbar）μ=mh 时
  `d(iΠ_H)/ds=-4.8769e-5+0.0286183 i`，μ=mχ 时为 `-4.8769e-5+0.772305 i`；
  无外腿反项组合，量级不足以单独解释 −6.03。
- 正文记号：`main.tex` 中 `O(g^2)` 的 g 与 ψ Yukawa `g≈4.49e-8` 冲突；
  实际规范/热修正是 SM 耦合的 O(e²/16π²)，建议改记号（尚未改）。
- 新脚本：`wolfram/scripts/audit_unclosed_issues.py`、
  `audit_channel_universality.py`、`gen_channel_g0g0_1pi.wl`、
  `reduce_g0g0_1pi.wl`、`eval_g0g0_1pi.wl`、
  `gen_channel_gpgn_1pi_v2.wl`、`reduce_gpgn_1pi_v2.wl`、
  `eval_gpgn_1pi_v2.wl`、`gen_convert_h_selfenergy_cov.wl`、
  `reduce_se_h_cov.wl`、`eval_se_h_cov_deriv.wl`。
- 状态 JSON 的 `followup_diagnostics_2026_12_17` 字段记录同样内容；
  `wolfram_install_status.md` 末尾有同轮的中文日志。

## 8. 2026-12-17 15:xx 续：WFCorrection 路线纠正 + 两点函数

- 修正色因子后重转并约化全部 208 图（`fc_lo_top{1..13}_sub_cf.wl`、
  `_reduced_cf.wl`；日志 `convert/reduce/eval_all_loops_cf.log`）。
  41 张 1PI = 完整表块 1+4+6+7，复现旧 M1。其余 167 = 块
  {2,3,5,8,9,10,11,12,13}，是 WFCorrection（外部自能）而**不是**缺失的
  顶点图：148 张带在壳外腿传播子极点（块 2,3,8,9,10,11,13）、
  2 张带非极点外腿分母（块 5）、17 张约化恒零（块 12）。
  例如块 2 和 = −5.41e11 i/(k2²−mh²)，块 13 有 1/((k1+k2)²−mχ²)。
  **不能把 167 张在壳直接加到 41 张顶点上**；它们应由 LSZ 的场强/混合
  反项吸收。正确 on-shell 对象 = 41 张 1PI 顶点 + 反项。
- 新两点函数（Feynman 规范）：
  - χ 自能导数 s=mχ²：−5.604e−13 −1.0824e−11 i（pole 0）→ 可忽略；
  - H–χ 混合：p²=mh² 有限部分 ~1e−14（零）；p²=mχ² 为
    1.765e8 −1.124e8 i（μ=mχ），混合角 ~1.8e−19 → 对振幅可忽略；
  - H 自能导数：μ=mh 时 −4.877e−5+0.028618 i（Re Π'≈2.9%），
    μ=mχ 时 −4.877e−5+0.772305 i；pole 0.014157 i。
  外腿场强（即使 μ=mχ 的 77%）不足以抵消 −6.03。
- 因此剩余大有限项只能来自 **算符/gχ 反项的有限部分（gχ 的匹配）** 或与
  其它规范依赖项相消。`−gχχ|DH|²` 是 dimension-5，未指定
  `gχ=1/(M_Pl sqrt(6+1/ξ))` 的量子匹配时，物理 NLO 宽度并不唯一。
  “167 张 WFCorrection 直接相加”的旧路线应停止。
- 全部细节：`wolfram/results/unclosed_followup_2_2026_12_17.md`；状态 JSON
  `followup_2_diagnostics_2026_12_17`；新脚本
  `convert_all_loops_cf.wl`, `reduce_all_loops_cf.wl`, `eval_all_loops_cf.wl`,
  `gen_convert_two_point_cov.wl`, `reduce_two_point_cov.wl`, `eval_two_point_cov.wl`。
- 随后按上述结论改了 `main.tex` 的记号/限制说明（不改数字）：摘要、Benchmark
  conventions、§IV 的 `O(g²)`→`O(g_2²/16π²)`/one-loop electroweak，并在摘要、
  Revision note、结论说明 gχ 的 UV matching 条件；已重新编译 59 页，
  `v3_verify.py`/`verify_v3_claims.py`/`v3_regression.py` exit 0，layout 19/0。
  新哈希见文首。

## 9. 2026-12-17 15:50：树级 χHH 归一化待纠正（因子 2 → 宽度因子 4）

- 从主稿自己的 Eq. (789)：`Lkin=1/2(dχ)²+Ω^{-2}|DH|²`，
  `φ=ln(Φ/ΦV)`、`Ω=e^φ`、`dχ/dφ=M√(6+1/ξ)`，所以
  `Ω^{-2}=e^{-2χ/f}`，`|DH|²` 的线性项是 `−(2/f)χ|DH|²`。
  当前 Eq. (346)–(364) 写成 `−gχχ|DH|²`（`gχ=1/f`）——少了因子 2；
  因而顶点/振幅少一半，总宽少 1/4。正确总宽（同样 gχ）：
  `Γ = gχ² mχ³/(8π) = mχ³/[8π M²(6+1/ξ)] = 35.74 GeV`
  （当前 8.935 GeV）。
- 自洽重算（同 `chi_to_hh_check.py` 的 N(T)、λ0(N) 插值与
  `rematch_after_higgs.py`）得到：`Γ=35.2850416 GeV`,
  `T_reh=5.011163e9 GeV`, `N=51.277960`, `λ0=6.380820e-8`,
  `mχ=3.175538e13 GeV`, `ns=0.9625130`, `r=0.0040512`,
  `g=3.204465e-8`, `mψ=2.342048e10 GeV`。这组数值现已写入
  `chi_to_hh_check.json` 作为 active benchmark；旧 `32π` 点存在
  `superseded_wrong_32pi_point`。旧 `8π` 公式
  （`archive/v3_before_tree_factor4/main.tex`）其实与 `e^{-2φ}` 一致；
  FeynRules/FeynArts 检查只验证模型内部（`gchi` 作为独立输入），
  查不出共形因子的 2。
- **16:00 已应用**：`main.tex` 的 headline（N=51.28, T=5.01e9, ns=0.9625,
  r=0.00405, λ0=6.38e-8, Hinf=1.60e13, Γ=35.3, g=3.20e-8, mψ=2.34e10,
  mψ/Hinf=1.43e-3）及 Table 1 benchmark 行、推导段都已改；
  `chi_to_hh_check.py`、`rematch_after_higgs.py`、`v3_verify.py`、
  `verify_v3_claims.py`、`v3_regression.py`、`audit_repository_layout.py`、
  README 同步更新。重新编译 59 页，三个 v3 gates exit 0，layout 19/0。
  Table grid 的 N=51 行（r=0.00409、Hinf=1.61e13）被恢复，不能被全局替换误伤。
- 树级因子 4 不解释 NLO −6.03；`M1/M0` 在整体缩放 gχ 下不变。
  `wolfram` 圈图模型里的 gchi 仍为旧 1/f 数值，只可用于比值，
  绝对 NLO 需改成 2/f；共形异常通道（χGG 等）是否同因子需另查。
- 文件：`wolfram/results/tree_normalization_audit_2026_12_17.md`，
  `scripts/audit_tree_normalization.py`，`scripts/tree_normalization_recheck.json`。

## 10. 2026-12-17 16:20：41 图大实部是电弱 Sudakov 双对数（修正此前判断）

- 此前根据 μ 扫描说“大实部是 finite constant、不是大对数”不完整。μ 扫描只
  测到没有明显的 ln μ 依赖；固定 μ=mχ、把 mW 与 mZ 一起乘 s=1,2,10,100
  （`eval_vertex41_mscan.wl` / `logs/eval_vertex41_mscan.log`）时，
  `Re(M1/M0)` 从 −6.0326→−5.7095→−5.0089→−4.0887，几乎严格按
  `A ln²[mχ/(s mW0)] + B`，A=−0.0086366，B=0.13476，残差 ~4e−3。
  A ≈ −3.24 g₂²/(16π²)。在物理点 A ln²≈−6.03，与直接算吻合。
- 这说明 −6.03 很可能是**电弱 Sudakov 双对数**（硬 mχ 与软 mW 之比），
  不是普通阈值常数。若在完整规范不变 on-shell 振幅中保留，则
  δΓ/Γ ~ 2Re ≈ −12（−1200%）；必须做 Sudakov/RG 重求和，普通固定阶
  微扰与树级宽度都可能不可靠。
- 目前仍是规范依赖的 41 图 1PI 子集，系数需在完整组合中确认；
  但“先做 leading-log 重求和”已是合理主攻方向，不能再把树级结果当作
  已足够可靠的 leading-order 预测。
- 报告：`wolfram/results/sudakov_mscan_audit_2026_12_17.md`；
  状态 JSON `sudakov_mscan_2026_12_17`。
- 16:20 又对 G0G0、G+G− 通道做同样 m 扫描：三个通道都是负的 ln² 斜率；
  hh 与 G0G0 的 A 几乎相同（−0.008637 与 −0.008564，差 0.8%），
  G+G− 为 −0.006779（约小 21%）。三个通道都显示大双对数，但 1PI
  子集内系数并非完全普适；完整 inclusive/规范不变计算需再核对。
- 16:35 进一步论证（未做新数值）：这个双对数是末态外腿 Sudakov 因子。
  总宽度 Γχ 是 inclusive 的，可由 χ 两点函数虚部给出；末态 Higgs 带弱
  同位旋，软规范玻色子实辐射（χ→HH+V 等）按 KLN/幺正性应与虚修正的
  ln²(mχ/mW) 相消。χ 初态是 SU(2)×U(1) 单态，且总宽度无 veto，满足
  完全 inclusive 条件。若成立，T_reh 的 inclusive width 不含该双对数，
  35.3 GeV 树级 leading 仍可用；但排他 HH 分支比仍有 Sudakov 压低。
  这只是论证，需显式算 χ→HH+V 软辐射或两圈 χ 自能虚部来兑现。
  报告 `wolfram/results/inclusive_sudakov_argument_2026_12_17.md`；
  状态 JSON `inclusive_sudakov_argument_2026_12_17`。
- 16:45 用 FeynArts 探测 0-loop 1→3（`probe_real_emission.wl/log`）：
  hhZ/hhW/hhγ 树级全为 0；而 hG0Z 6 图、G+G−Z 6 图、G+G−γ 5 图、
  hG∓W± 6 图、G0G∓W± 5 图非零。即软 V 发射会翻转 SU(2) doublet
  分量（h↔G0 等），因此 Sudakov 抵消只能出现在 h,G0,G± 四分量总和
  （总宽度），不会出现在排他 hh；这恰好支持 inclusive 论证。
  仍需显式软极限/相空间积分验证 ln² 系数。
- 16:55 从 `tree_hg0z_conv.wl` 的 6 个树振幅提取了 h G0 Z 的
  k3→0 软极限：`iM_soft = [gχ e/(2 cW sW)] (k1·k2)
  [k2^μ/(k2·k3) − k1^μ/(k1·k3)] ε_μ + O(k3^0)`。这是标准 eikonal 流；
  单通道软辐射的 ln² 系数估算 g_eff²/(4π²)=3.47e−3（g_eff=e/(2cWsW)），
  约为虚拟宽度双对数系数 0.01728 的 20%。仍未对全部 doublet/gauge
  通道求和，也未做完整三体相空间积分。
- 17:10 从 5 个通道的 FeynArts 树振幅（`tree_*_conv.wl`；`gen_all_real_channels.wl`）
  提取全部 eikonal 耦合并求和：Σg_eff²=0.694736=2(g₂²C_F+g₁²Y_H²)。
  `scripts/inclusive_eikonal_sum.py/.json` 给出实辐射 LL 系数
  0.0175979，与 41 图虚修正宽度系数 2A=0.0172732 之比 1.0188
  （split W/Z masses 时 1.0148）——**leading-double-log 相消在
  1–2% 内数值验证**；残差为质量对数/光子调节/次领先项。
  仍是 eikonal/LL 求和，不是完整三体相空间或规范不变 NLO。
  报告 `wolfram/results/inclusive_sudakov_argument_2026_12_17.md`。

## 11. 17:45 开始按用户要求执行剩余任务：单对数 RG 记账

- 计划/进度报告：`wolfram/results/nlo_rg_scheme_progress_2026_12_17.md`。
- 41 图 μ 扫描（`eval_vertex41_muscan.log`）：P=−2.2820858e5 i GeV，
  2P=−4.5641716e5 i GeV；125→mχ 的 finite 斜率
  −4.5629052e5 i GeV，与 2P 差 0.028%（舍入）。
  P/M0=−0.00269661，而 g₂²/(16π²)=0.00266233，比值为 −1.0129。
  这是 Feynman 规范 41 图子集的 pole/斜率，不是已证明的物理反常维度。
- H 自能导数：P_H=0.0141573385 i，125→mχ 斜率 0.0283146770 i，
  与 2P_H 相符到 1e−11；χ 自能导数可忽略。
- 脚本 `scripts/single_log_rg_check.py` → `scripts/single_log_rg_check.json`。
- scheme/matching 与完整 LSZ/Rξ 仍未完成；当前没有新的物理 NLO 数值。
  状态 JSON 新字段 `rg_single_log_analysis_2026_12_17`。
- **18:10 重要审计发现**：`chiSM.fr` 只有 `LSM + Lchi`，Lchi 中没有
  χ–费米子耦合；`SMchi_FA.gen/.mod` 含 S[100]+费米子的顶点数=0，
  `fc_lo_41_1pi_sub.wl` 中 F[ 和 U[ 计数均为 0。而主稿 Eq. (gchiff)
  有残余 `gχff ~ m_f/f`。因此完整的 conformal-factor 理论还有
  χ→ff→HH 费米子三角 1PI 图，既不在 41 图也不在 208 图里。
  现有 41/208 只是简化模型 `LSM − gχχ|DH|²` 的图。需要扩展
  FeynRules 模型把 χff 等 Ω 诱导耦合加回去，才能谈“完整 on-shell”。
  这不改变树级 benchmark，也不影响 gauge-Sudakov 的 LL 分析。
  状态 JSON 新字段 `loop_model_fermion_gap_2026_12_17` 及
  `missing_to_close_NLO` 第一条。
- 18:30 对缺失费米子圈做量级粗估：顶部夸克相对树级
  ~ y_t²/(16π²)·m_t/mχ ≈ 3e−14（宽松估计），数值上很可能无关紧要；
  形式上仍必须加入才能闭合 MSbar pole/规范不变 matching。
  报告 §7c。
- 18:50 建立 trial 模型 `chiSM_ff.fr`（`build_chimodel_ff.py`）：
  Lchi 系数改 2gchi，并加入 `-gchi chi LYukawa`（Yukawa×(1−gχχ)）。
  FeynRules export `SMchiFF_FA:*` 143 顶点（原 130）、FAPatch 成功。
  图数：full 208→505，noWF 41→257；noWF 块 {26,5,5,5}→{188,5,32,32}，
  额外 216 张（含费米子，新 noWF 文件 F[ 594 次）。这些新图还需
  convert/reduce/evaluate，且 (1−gχχ) 线性近似有系数模糊性。
  还是 simplified model 的 41 图数字；trial 仅图数。
  状态 JSON `trial_chiff_model_2026_12_17`；报告 §7d。
- 19:10 把 trial 的 257 张 noWF 图全部 convert（`convert_ff_nowf.wl`，
  块 188/5/32/32；修了两处脚本坑：先初始化 M$FACouplings，且在替换
  之前按块拆分 FAFeynAmpList）→ reduce（`reduce_ff_nowf.wl`）→
  eval（`eval_ff_nowf.wl`，log `eval_ff_nowf.log`）。
  **19:35 发现并修正 eval 顺序 bug**：必须先 Get/替换 reduced 文件，
  后 Install LoopTools；否则无条件 B0 解析到 LoopTools`B0、Cases 只认
  FeynCalc`B0，pole 错误、有限部分偏（假贡献 +1.678e6 i）。
  错误日志 `eval_ff_nowf_wrong_order.log`；该 0.16% 结果是假象，已撤回。
  修正后 new total = −1.20965236e8 −1.02104874e9 i GeV = 2×old41
  （差 −1.37e−5 −1.341e−3 i GeV）。Δ_ferm 很小：占总 2Re 的 −1.31e−12。
  新 R=−6.032568324797+0.714688i，2Re=−12.065136649594；与旧×2一致。
  原先 7c 的 3e−14 粗估定性正确（实际相对 1.3e−12，差 ~40 倍）。
  汇总：`scripts/eval_ff_nowf_summary.py/.json`；状态 JSON trial 字段
  `evaluation`；报告 §7e、§7c 已更正。
- 19:50 README 的 NLO caveat 已更新：41 图属于 simplified model；
  trial χff 模型 505/257 图、费米子贡献 ~1e−12、无 NLO 数字。
  layout audit 19/0。

## 12. 2026-12-17 20:00：用户选定路线 B（纯 EFT + 指定 scheme）

- 新报告 `wolfram/results/eft_scheme_rg_2026_12_17.md` 给出：
  gχ(μ) 与 χff 系数用 MSbar，外场/质量 on-shell，μ0=mχ，gχ(μ0) 为输入；
  一圈振幅结构；RG 方程 \(\mu dgχ/dμ=γ_g gχ\) 及解；
  finite counterterm 只由 UV matching 决定；partial Feynman-gauge slope
  −0.0054 不是 gauge-invariant anomalous dimension。
- main.tex 加入 hybrid EFT scheme 段（NLO caveat 后），重编译 59 页；
  v3 gates/claims/regression/layout 全过。新哈希：
  tex `ffff888c3c4f51921787e99093a0ec034ba56247669ac2c537138386a80c948d`
  pdf `b502c9456206f115751413436ade56f6ea952e4c4b20a10a3220ef2461afd1ae`。
- 状态 JSON `manuscript_wording_fix_2026_12_17.eft_scheme_paragraph_2026_12_17`。
- 20:20 首次 Rξ 尝试：`GaugeRules->{_FAGaugeXi->2}` 重生成 41 noWF 图，
  转换/约化/评估（`probe_xi_vertex.wl`, `convert_xi2_41.wl`,
  `reduce_xi2_41.wl`, `eval_xi2_41.wl`）。ξ=1 total
  −6.0483e7−5.1052e8 i；ξ=2 total 1.7338e13−1.3980e13 i，
  2Re 从 −12.065 变成 −3.30e5，最大单图 1.00e13。说明 41 图子集
  强烈依赖 ξ，缺完整反项的 1PI 数没有物理意义；这不是规范不变性
  验证，完整 Rξ 检查仍未完成。`scripts/xi_gauge_compare.py/.json`；
  状态 JSON `rxi_attempt_2026_12_17`。UV matching 仍是限制；无数值 NLO。

## 13. 2026-12-17 20:40：提交前清理与 README/checklist 完成

- 新增 `SUBMISSION_CHECKLIST.md`；README 加 “One-loop / NLO work-area reading guide”
  与新的 submission packaging（新 zip、不要上传什么、过期 zip 已归档）；
  `wolfram/README.md` 更新当前状态、trial χff 图数表和 NLO 文件链。
- 主稿提交语言清理：header 注释 32π→8π；Code availability 改指 v3 gates；
  去掉/改写 v3/Revision note/README 内部措辞；重编译 59 页，gates 全过。
  新哈希 tex `ffff888c3c4f51921787e99093a0ec034ba56247669ac2c537138386a80c948d`
  pdf `b502c9456206f115751413436ade56f6ea952e4c4b20a10a3220ef2461afd1ae`。
- 生成 `submission/EPJC_v3_source_2026-12-17.zip`（最终 921,279 bytes,
  sha256 8182cfcd0172de587635414e7c3591b7488e1ed7cc9526a92a612d8a5d45d68c）：
  main.tex/main.pdf/sn-jnl.cls/sn-mathphys-num.bst/figures*.pdf。
- 删除了临时 `scripts/_diff.txt`、旧 `Suppl_Source_Files.zip`、旧
  `archive/original_v1/main.tex.pre-patch.bak`。
- 2026-12-17 21:00 清理 `review_workspace/` 与 `archive/`：8 个 v3 关键文档
  移到 `docs/v3/`（索引 `docs/README.md`），`main_v3.before_tree_factor4.tex`
  移到 `archive/v3_before_tree_factor4/main.tex`；其余约 160 个旧过程脚本/
  日志/PDF 页面图/中间快照等已删除。README、handoff、wolfram 报告中的引用
  已同步（main.tex 仅改注释后重新编译：tex 51912886..., pdf 59440827...）。
- 仍保留：`archive/original_v1/`（冻结 v1，layout 审计需要）、
  `archive/v3_promotion/`（提升前 v3，layout 审计需要）、
  `archive/v3_before_tree_factor4/`（树级审计引用）、`docs/v3/`。
- 仍待作者操作：commit/push（当前大量 v3 文件未跟踪/修改），cover letter，
  以及是否接受保守 claim 的最终判断。

## 14. 2026-12-17 19:20：按作者确认的五项选择完成最终统一

- 作者选择：全部重算统一到新 benchmark；主文 NLO 段压缩、细节进附录；
  保留 U(1)_D 构造并补 anomaly check/caveat；删除 HuCompanion 引用并改写；
  hard-tadpole 先独立复核。
- **全稿统一到 N=51.28 / derivative-Higgs benchmark**。删除旧的
  “tables still use anomaly benchmark” 段落与旧 transition-only 表；
  Table 2 改由 `scripts/treh_error_band_v3.py`（新文件，锚在
  T=5.011e9 GeV, g=3.2045e-8）生成。全稿旧数值（g=1.5e-7, mψ=1.1e11,
  N=50.7 等）只保留在扫描表/说明/历史报告中。
- **修正 mψ/Hinf**：之前 1.429e-3 把 mψ 除以旧谱背景的 Hinf=1.6388e13；
  benchmark Hinf=1.59961e13 给 **1.46414e-3**。`v3_verify.py` 已改，
  `verify_v3_claims.py` 的 paper value 改 1.46e-3、容差 4e-3；
  `v3_regression.py` 改为与 mψ/Hinf(new) 比较。`rematch_after_higgs.json`
  旧字段保留并加 `m_over_Hinf_note` 解释其背景定义。
- **NLO 主文压缩**：只保留 “single-log/finite matching not computed; no NLO
  width” 和 “Appendix~\ref{app:nlo}”。新附录 “One-loop electroweak status:
  Sudakov check and EFT scheme” 收录 Sudakov LL 检查、eikonal 系数与 hybrid
  EFT scheme 原文。总页数仍 59。
- **U(1)_D**：补 `∑q³=0`、`∑q=0`、SM mixed 与 residual Z2 anomaly checks；
  明确高能轻子/标量 masses、portal 和 cosmology unspecified。
- **HuCompanion 全部删除**（5 处引用 + bibitem）；相关句子独立陈述。
- **hard-tadpole 独立算术复核**：`scripts/audit_hard_tadpole_v3.py` →
  `scripts/hard_tadpole_v3.json`。新基准给 mΦ=2.611e14,
  frame factor=4.5698e3, c=3.8106e39, φmin=1.0465e-25, 2φmin=2.093e-25,
  Δw/w=5.672e-60, Ricci δφ/φ=3.096e-111, δV/V=~7.0e-111,
  Δw_Ricci=2.108e-223, φmin/Ricci≈10^85.5。正文相应数字已更新，
  该节保留正文。
- 长公式用 aligned 拆分，最终 0 overfull box、0 undefined references；
  59 页。最终哈希：tex 47e54e1b..., pdf bd3e0977...。
- gates: v3_verify / verify_v3_claims (14 claims, 0 fail) / v3_regression /
  layout 19/0 全通过。图 1/3 改用 N=51.27796 重新生成。
- 待办：重生成 `submission/EPJC_v3_source_2026-12-17.zip` 与新 hash；
  commit/push；cover letter。
