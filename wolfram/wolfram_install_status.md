# Wolfram Engine / FeynCalc 工具链状态（2026-12-16）

## 已完成：Wolfram Engine 14.3

- 安装位置：
  - `C:\Program Files\Wolfram Research\Wolfram Engine\14.3\`
  - `C:\Program Files\Wolfram Research\WolframScript\`
- `wolframscript -version` → `WolframScript 1.13.0 for Microsoft Windows (64-bit)`。
- 激活：使用账号产品页的免费 Activation key 执行
  `...\14.3\wolfram.exe -activate <key>`；密码文件写入
  `C:\Users\64687\AppData\Roaming\WolframEngine\Licensing\mathpass`。
  （激活 key 与账号密码不写进仓库。）
- 验证：`wolframscript -code "Print[1+1]"` → `2`，exit 0。

### 网络说明

`wolframscript` 使用 WinHTTP 系统代理；原先 WinHTTP 为 Direct，而浏览器走
v2rayN 的 127.0.0.1:10808，导致 `Could not connect to wolframcloud.com`。
已执行（管理员提权）：
```
netsh winhttp set proxy proxy-server="http://127.0.0.1:10808" bypass-list="<local>"
```
之后 Cloud 登录/认证正常。

## 已完成：FeynCalc + FeynArts

- FeynCalc **9.3.1**（Gitee 镜像 `LaudateCorpus/feyncalc` 的 hotfix-stable 归档；
  GitHub 官方直连只有几十 KB/s，故用该镜像），安装到
  `C:\Users\64687\AppData\Roaming\WolframEngine\Applications\FeynCalc\`。
- FeynArts **3.11**（官方 feynarts.de tarball），安装到
  `...\Applications\FeynCalc\FeynArts\`。
  tar 的两个 symlink（SMc.mod、THDMQCD.mod）在 Windows tar 下跳过，已复制为
  SM.mod、SMQCD.mod 的实际副本补齐。
- FeynCalc 加载 FeynArts 时，旧 FAPatch 的 ChoiceDialog 在非交互脚本中会无限
  重试；已对本地安装副本的 `Feynman/FAPatch.m` 将这一处提示改为自动 True
  （备份 `FAPatch.m.bak_auto`），使 `$LoadFeynArts=True; Get["FeynCalc`"]`
  自动完成 FeynArts 补丁。
- 验证输出：
  - `$FeynCalcVersion = 9.3.1`
  - `$FeynArtsDirectory = C:\Users\64687\AppData\Roaming\WolframEngine\Applications\FeynCalc\FeynArts`
  - `Patching FeynArts... done!`
  - `FeynArts 3.11 ... patched for use with FeynCalc`

## 已解决（2026-12-17 12:35）：FeynRules → FeynArts 导出与模型验证

### 旧任务为什么“没有退出但不出文件”

2026-12-17 12:26 检查时，两个旧 `wolfram.exe`（PID 9096、15356）都还活着，
但分别已空转约 50,300 和 46,250 CPU 秒：

- 日志分别停在 `98 vertices obtained.` 和 `70 vertices obtained.` 后
  16/15 小时，无更新；
- 输出目录为空；
- 每个进程只有一条线程 100% 占 CPU，10 s 内无文件读写，已非正常计算。

根因有两个，均已修复：

1. **Wolfram Engine 14.3 保护了 `Commutator`、`MatrixSymbol`**，FeynRules
   给它们附加定义时出现 `SetDelayed::write: ... is Protected`。这使
   FeynArts 接口在顶点后的后处理中卡住（旧日志已归档为
   `write_feynarts_model_run2_FAILED_protected.log` 和
   `write_bosonic_model_FAILED_protected.log`）。已在本地安装的
   `FeynRules/FeynRules.m` 主核及所有并行子核加载前加入
   `Unprotect[Commutator, MatrixSymbol]`（备份
   `FeynRules.m.bak_20261217_fix`）。修复后加载无 Protected 警告。
2. **`chiSM.fr` 的 `Lchi :=` 换行把相互作用项截掉了**。原写法第一行结束
   就完成了 `SetDelayed`，下一行以 `- gchi ...` 开头成为独立表达式，
   所以 `Lchi` 实际只有 χ 动能与质量项，`FeynmanRules[Lchi]` 返回
   0 顶点，导出的模型只有 SM 的 93 个顶点、完全没有 χ 耦合。已把
   `Lchi :=` 改成完整一行（并同步修好 `build_chimodel.py`）。修复后
   `FeynmanRules[Lchi]` 返回 **3 个顶点**：
   χ-H-H、χ-G0-G0、χ-GP-GPbar，均为 `I*gchi*SP[p_i,p_j]`。

修复后导出成功（`write_feynarts_model_fixed2.log`，exit 0）：

- FeynRules **2.3.49**（模型文件版本号仍是 1.4.7）；
- 101 possible vertices → **96 vertices** = SM 93 + χ 3；
- 生成 `D:/work/papers/llun/wolfram/models/SMchi_FA.mod`（17,982 B）、`SMchi_FA.gen`
  （7,161 B）、`SMchi_FA.pars`（2,261 B）；
- 旧的 93-顶点无 χ 输出留档为 `SMchi_FA_93nochi.*`，不用于计算。

### FeynArts / FeynCalc 验证

- 已把输出复制到 FeynCalc 的 FeynArts `Models/`，并运行
  `FAPatch[PatchModelsOnly->True]`，将新 `.mod/.gen` 适配成
  FeynCalc/FeynArts 兼容的 `FAFourVector` 等命名（未打补丁的生成原件
  仍在 `wolfram/models/`；安装目录里是后处理副本）。
- FeynArts 3.11 + FeynCalc 9.3.1 成功初始化该模型：44 particles in
  17 classes、96 vertices。
- `CreateTopologies[0,1->2]` + `InsertFields[S[100] → S[1]S[1]]` 成功；
  `CreateFeynAmp` 得到 `I*gc14*FAScalarProduct[p1,p2]`，`gc14 -> gchi`，
  与手写树级顶点一致。同理 χ-G0-G0、χ-GP-GPbar 各 1 个树图。
- `CreateTopologies[1,1->2]` + `InsertFields[S[100] → {S[1],S[1]}]`
  成功生成 **10 个顶层拓扑块**（`validate_smchi_feynarts2.log`，exit 0）。
  2026-12-17 精确导出后核实：这 10 块含 **162 张粒子级一圈图**
  （`Length[CreateFeynAmp[...]]=162`；见 `smchi_diagrams_summary.txt`）。
  此前把 `Length[diags1]=10` 直接写成“10 个图”不准确，已在此更正。

一键加载 FeynCalc/FeynArts 的脚本需在 `Get["FeynCalc`"]` 前加
`Unprotect[Commutator, Discard, MatrixSymbol]`，否则 Mathematica 14.3
会在加载阶段报受保护符号错误。非交互脚本用 `Exit[0]` 正常退出。

### 仍未完成

1. 对生成的 162 张一圈图做 FeynCalc 振幅、费米子/规范指标化简、
   一圈张量积分和 on-shell 波函数/质量重整化；
2. 检查所有两体终态（含 G0G0、GP GPbar）与树图的关系，构建 IR-safe
   的 inclusive 宽度；
3. 用真正的一圈 Γ 重算 T_reh→N→g→mψ 固定点，再更新 main_v3 和 claims。

这一段记录的是 2026-12-17 上午的状态；随后树级归一化复核发现因子四
错误并已修正（见下节），一圈图也从“10 个项层块”细化为 162 张粒子级图。

## 2026-12-17 13:10：一圈计算的实际进度

### 树级归一化复核发现并修正了 v3 的因子四错误

- FeynRules `ComputeWidths` 对一个真实分量的结果为
  `gchi^2 (Mchi^2-2MH^2)^2 sqrt(Mchi^4-4Mchi^2 MH^2)/(128π |Mchi|^3)`。
  即单个实标量对振幅为 `gchi (mchi^2-2m^2)/2`（FeynRules 顶点
  `i*gchi*SP[p2,p3]` 已含两个全同场的 Wick 收缩），不是 `gchi mchi^2`。
- 四个实分量（h、G0、G1、G2）的总宽度因此是
  `gchi^2 mchi^3/(32π)`，不是 v3 第一版的 `/8π`。
  旧 v3 漏了 1/2 的振幅归一化和全同粒子相空间因子，宽度高估 4 倍。
- 已用 FeynCalc 从 FeynArts 树振幅独立核对：
  `I*gc14*FAScalarProduct[-k1,-k2]`，`gc14 -> gchi`；
  数值 `M0 = i * 8.46280296e7 GeV`。
- 已修正 `chi_to_hh_check.py`、`chi_to_hh_amplitude_check.py`、
  `v3_verify.py`、`verify_v3_claims.py`、`v3_regression.py`、
  `main_v3.tex`、`README.md`；重编译 `main_v3.pdf`。
  修正后的自洽点：
  `Gamma=8.935339834 GeV`, `T=2.521730900e9 GeV`, `N=51.05042052`,
  `lambda0=6.435714906e-8`, `mchi=3.189168931e13 GeV`,
  `g=4.492670317e-8`, `mpsi=3.283557954e10 GeV`。
- 原 `main.tex` 未改（SHA256 仍为
  `4E246F44231B23C924090FBC8ACEF8AF730015EF896B6F2FD84E2A1EF895AEC2B`）。

### 一圈图生成、分类与局部约化

- 全拓扑 `CreateTopologies[1,1->2]` 含 10 个顶层块、**162 张粒子级图**。
  用 `ExcludeTopologies -> {WFCorrections}` 后只剩 **11 张 1PI 三顶点图**：
  8 张三角图 + 3 张含四次顶点/环的 bubble 图。其余 151 张是外腿
  自能/蝌蚪/可约图，须用 LSZ/on-shell 波函数重整化而非直接相加。
- 11 张 1PI 图已 FCFAConvert 为 FeynCalc 振幅并用 `TID[...,q,
  ToPaVe->True]` 化为仅含 `A0,B0,C0` 的表达式；
  结果汇总在 `fc_lo_11_pave_raw.wl`、`fc_lo_11_onshell_D.wl`、
  `fc_lo_11_total_together.wl`。
- H 自能：44 张粒子级 1PI 图，已完成 `DiracSimplify` + `TID`，结果在
  `fc_se_h_reduced.wl` / `fc_se_h_total_s.wl`。
  χ 自能：3 张图（gchi^2 极小，供数值核对）。
- 数值积分：使用 LoopTools 2.16 的预编译 MathLink 可执行文件
  (`D:/work/papers/llun/wolfram/vendor/looptools/LoopTools.exe`)；运行时需其同目录
  `cygwin1.dll` 及 Wolfram 自带的 `ml64i4.dll`。
  已通过 Mathematica `Install[...]` 调用 `B0/A0/C0/DB0`。

### [已作废] 第一轮 Feynman-gauge 数值结果

> **2026-12-17 13:40 更正**：本节及下一节的全部数值来自只使用了普通偏导数的
> 中间模型，漏掉协变导数中的 χ–W/Z 耦合，不是物理结果；已归档到
> `invalid_partial_derivative_20261217/`。见文末“协变导数修正”一节。

- 11 张 1PI 顶点图在 Feynman 规范、`D=4-2eps`、`mu=mchi` 下：
  UV 极点（在乘以 `(2π)^-D` 的 FeynCalc 归一化下）
  `i * 330250.3418`；仅去掉 MSbar 极点后的有限部分
  `-6.048261806e7 - i 4.784123769e8 GeV`（`eval_vertex_msbar.log`）。
  树振幅 `M0=i 8.462802962e7 GeV`，故 1PI 顶点部分的复数比
  `M1/M0 = -5.65312 + 0.714688 i`
  （`mu=mchi`；μ 从 `mh` 到 `10 mchi` 实部在 -5.86 至 -5.64 间，
  虚部固定 0.714688，`eval_vertex_muscan.log`）。
  单是这 11 张图的干涉项会给出 `δΓ/Γ = -11.31`；**但这不是物理的
  Sudakov 修正**：这个数主要是 Feynman 规范下的 Goldstone–W/Z 混合
  三角图，在 unitary 规范中根本不存在。这里保留它仅作为规范检查的
  反例，绝不可写入物理结论。
- Feynman-gauge 的 H 自能导数（`mu=mh`）数值
  `d(iΣ)/ds = -1.76e-5 - i 0.00211823`（`eval_se_h_deriv.log`），
  对应 |Re Π'|≈2.1e-3，即 H 波函数重整化约 0.2%，远不能抵消上述
  大双对数。此处尚未完成 on-shell 质量/场强反项的系统组合；μ 依
  赖性仅表现在虚部（来自轻费米子阈值），仍需核验。
- 这一轮 Feynman-gauge 的顶点数不能直接作为完整 NLO 宽度；
  必须做规范不变组合。论文 headline 仍是已修正的 **树级** 结果。

### 相关文件

- `smchi_diagrams_summary.txt`, `parse_fa_diagrams.py`（162 图分解）
- `fc_lo_top{1..10}_sub.wl`, `fc_lo_11_pave_raw.wl`（一圈振幅/约化）
- `fc_se_h_sub.wl`, `fc_se_h_reduced.wl`, `fc_se_chi_sub.wl`（自能）
- `eval_vertex_msbar.wl/log`, `eval_vertex_muscan.wl/log`,
  `eval_per_amp.wl/log`, `eval_se_h_deriv.wl/log`（数值检查）

## [已作废] 2026-12-17 13:25：unitary-gauge 交叉检查

> **2026-12-17 13:40 更正**：本节基于漏用协变导数的模型，`-2.78%`、
> `-1.81%` 和“临时合计 -4.54%”全部撤回，不可引用。此节的教训仅是：
> 顶点图的规范依赖必须在完整协变模型中重新检查。

- 新建 `chiSM_unitary.fr`（`FeynmanGauge=False`，并从 Lchi 展开式中也
  去掉 Goldstone 分量）；导出 `SMchiU_FA.mod/.gen/.pars`（32 vertices），
  装入 FeynArts + FAPatch。全一圈 111 张图，去掉 WFCorrections 后只剩
  **3 张 1PI 顶点图**：H-H-H 三角图、χ-loop 三角图（gχ³ 可忽略）、
  以及 H-H 四次顶点的 bubble 图。Feynman-gauge 中含
  Goldstone–gauge 混合的三角图在 unitary 规范下没有对应物，说明前一轮的
  `δΓ/Γ=-11.3` 不是物理结果。
- 三张 unitary 图已用 `DiracSimplify + TID` 约化（`reduce_unitary_3.wl`、
  `fc_unitary_1pi_reduced.wl`）。在 `mu=mchi`、只保留有限部分：
  `M1 = 650889.098 - i 1.175889720e6 GeV`，
  `M1/M0 = -0.0138948 - 0.00769118 i`，
  `δΓ/Γ|vertex = 2 Re = -2.779%`（`eval_unitary_vertex_reduced.log`）。
  改变 mu=mchi/2、2mchi 时分别约 -2.10%、-3.46%。
- unitary 规范 H 自能需从显式有理被积函数取 ξ→+∞。直接对
  `FeynAmpDenominatorExplicit` 后取极限，再用匹配器转回 FAD，再 TID
  （`limit_unitary_se_explicit.wl`, `reduce_unitary_se_explicit.wl`），
  得到 34 张图、无 ξ 依赖的约化结果 `fc_unitary_se_h_explicit_reduced.wl`。
  `d(iΣ_H)/ds` 在 p²=mh²、mu=mh 的有限部分为
  `-1.76e-5 + i 0.01840415`；对应 Re Π'≈+0.018404，残数因子
  Z_H≈1/(1+Π')≈0.98193，即两条 H 外腿给约 **-1.81%** 的
  场强重整化因子（仍在检验其与 on-shell 反项的完整组合）。
- 若只作非常初步的组合（unitary 3 顶点图 + 上述朴素 Z_H，且 gχ 取
  MSbar at mu=mchi）：`δΓ/Γ≈ -4.54%`；这是 **未闭合的一圈估计**，
  不是最终宽度。尚未完成 gχ 的 on-shell/UV 方案定义、完整的
  on-shell 反项与参数重整化、χ 波函数/混合，以及其它终态。
- 因此当前不能更新固定点；`main_v3.tex` 仍是已修正的树级 benchmark。

## 2026-12-17 13:40：发现并修正协变导数遗漏（后续一轮全部重做）

- 发现 `chiSM.fr` 与 `build_chimodel.py` 中的 Lchi 使用了
  `del[Phibar] del[Phi]`，而不是物理算符要求
  `DC[Phibar[ii],mu] DC[Phi[ii],mu]`。旧模型因此没有 χ–W/Z 耦合，
  不是规范不变模型；前面基于其得出的所有一圈数值（包括 Feynman-gauge
  `-11.3`、unitary `-2.78%` 和临时 `-4.54%`）已全部作废并归档。
- 修正后重新导出并 FAPatch 两个模型（日志 `write_feynarts_model_covariant.log`、
  `write_unitary_feynarts_covariant.log`、`patch_smchi_feynarts_covariant.log`）：
  - `SMchi_FA`：130 vertices，13 个拓扑块 / **208 张粒子级图**，
    `ExcludeTopologies->{WFCorrections}` 后为 4 块 / **41 张 1PI 三顶点图**；
  - `SMchiU_FA`：38 vertices，全图 130，1PI 顶点图 4 块 / 12 张。
  旧输出保存在 `invalid_partial_derivative_20261217/` 及
  `*_partialD_invalid.*`。
- 208 张图已重新转换为 FeynCalc 振幅
  (`fc_lo_top1..13_sub.wl`, `convert_all_loops.log`)；41 张 1PI 顶点图
  已约化为 PV 标量积分 (`fc_lo_41_1pi_reduced.wl`)。
  在 Feynman 规范、mu=mchi、仅做 MSbar 极点扣除下，41 张图有限部分为
  `-6.048261806e7 - i 5.105243617e8 GeV`，对应
  `M1/M0 = -6.032568 + 0.714688 i`。逐图数值最大仅 O(1e8) GeV，
  不存在大数抵消；但这个大修正仍然只是**不完整的规范依赖 1PI 顶点和**，
  不含 167 张外腿/可约图及反项，不能作为物理宽度修正。
- 12 张 unitary 顶点图也做了显式 Rξ→+∞、FAD 转换、TID 和符号 ε 展开。
  50 位系数精度下有限部分仍为
  `-4.22567e12 + i 7.63369e12 GeV`，与 Feynman 规范的 41 图和中相差极大；
  因此它不能直接用作物理结果，说明必须完成剩余的
  WFCorrection/counterterm/on-shell 重整化组合。相关脚本：
  `convert_unitary_1pi_cov.wl`, `reduce_unitary_1pi_cov.wl`,
  `unitary_finite_series.wl`, `eval_unitary_finite_symbolic.wl`。
- 结论：**O(g²) on-shell 宽度尚未闭合**。在得到完整、规范不变的
  on-shell 组合之前，不更新固定点或正文数字；当前 headline 仍是修正后的
  树级结果。下一步必须处理 167 张 WFCorrections、场强/质量/耦合反项
  与方案定义，不能只引用 1PI 顶点部分。

### 后续核对（2026-12-17，协变模型）

- 用新的 `SMchi_FA` 重跑 `test_fc_tree.wl`：树的 FAFeynAmp 仍为
  `I*gc16*Pair[k1,k2]`，且 `gc16 -> gchi`；故协变导数修正不改变
  χ→HH 的树级耦合和树级宽度。
- 生成并约化了 Feynman 规范的 H→G0 混合自能（1 个拓扑块、31 张图；
  `count_feyn_mixing.wl`, `convert_reduce_feyn_mixing.wl`,
  `fc_feyn_se_hg0_reduced.wl`）。约化结果成对抵消，总和恒等于零，
  其导数也为零；符合 CP 选择，且说明混合不能抵消上面 Feynman-gauge
  1PI 顶点的巨大规范依赖项。仍须处理其余 WFCorrections 和反项。
- 尝试用 FeynRules 的 `OnShellRenormalization[Ltot]` 自动生成 on-shell
  反项（`test_feynrules_onshell.wl/log`）。在默认 `FlavorMixing->True`
  下经过参数/质量/蝌蚪阶段，到字段部分的
  `ComplexExpand`/`Refine` 时单核运行十余分钟、主核 CPU 超过 470 s 仍未
  产出，已停止；没有生成 `feynrules_onshell_counterterms.wl`。这条自动
  路径尚未得到可用反项，不能把未完成结果用于 NLO。

## 2026-12-17 14:30：未闭合一圈材料的后续诊断（不更新 NLO 数字）

详见 `results/unclosed_followup_2026_12_17.md` 与
`results/channel_universality_audit.json`。本轮只做诊断，树级 headline 不变。

- **“41 张 1PI”分类经桥检测确认无误**：实际选中的四块是 1 个三角块
  (26) + 3 个 bubble 顶点块 (5+5+5)，不含单内线桥。审计脚本：
  `scripts/audit_unclosed_issues.py`。
- **41 图大修正**：μ 从 125 GeV 到 10 mχ 扫描中实部严格不变，虚部相对
  变化 2.6%；dIm/dlnμ = -4.563e5 GeV 与 2×极点 (-4.564e5 GeV) 吻合。
  **但 16:20 的 mW,mZ 缩放检查**（固定 μ，s=1,2,10,100）表明
  Re(M1/M0) 几乎严格正比于 ln²[mχ/(s mW)]（A=-0.0086366, 残差~4e−3，
  A≈-3.24 g₂²/16π²）。所以先前“不是大对数、是有限常数”不完整：
  它是电弱 Sudakov 双对数，需重求和/RG 改进；见
  `results/sudakov_mscan_audit_2026_12_17.md`。
- **Unitary 12 图有 10^15 级相消**：最大单图 |finite| = 5.83e28 GeV，
  报告的总和 ~8.7e12 GeV；最大单图/总和 ≈6.7e15。把日志中 17 位浮点
  单图值直接相加只得到 ~1e13–4e13 GeV 的舍入噪声。50 位稳定只说明该
  符号流程可复现，不能把“Feynman −6 vs unitary 9e4”当物理信号。
- **新算 G0G0 与 G+G− 的 1PI 有限部分（同方案，均为规范依赖）**：
  hh 41 图 2Re = -12.0651；G0G0 25 图 = -12.0495；G+G− 70 图 = -13.2340。
  G+G− 与 hh 差约 10%；按树级相空间权重 (1/2:1/2:1) 加权
  (δ_hh+δ_G0+2δ_GG)/4 = -12.6457，与单用 hh 相对差 4.8%。
  所以“四个实分量共用同一个 NLO 修正因子”在 1PI 层面不成立；NLO 必须
  inclusive 地处理 hh、G0G0、G+G−（等价于 hh、ZZ_L、WW_L）。
  文件：`results/channel_universality_audit.*`；脚本
  `scripts/gen_channel_g0g0_1pi.wl`, `reduce_g0g0_1pi.wl`,
  `eval_g0g0_1pi.wl`, `gen_channel_gpgn_1pi_v2.wl`,
  `reduce_gpgn_1pi_v2.wl`, `eval_gpgn_1pi_v2.wl`。
- **完整 208 图转换的 SumOver 陷阱**：`convert_all_loops.log` 先报出块
  8/9/10（其后被 General::stop 抑制；实际块 8–12 共 6+18+6+18+6=54 个）。
  原始振幅有 54 个 `SumOver[Index[Colour,4],3]`，
  `DropSumOver->True` 会把它们丢掉。
  G+G− 中也有 12 个这样的项；本轮显式替换成 3 后重做，逐图有限部分与
  DropSumOver 版完全相同（这些含色费米子圈约化为 0），故 G+G− 结果不受
  影响。但已存的 `fc_lo_top8..*_sub.wl` 在用于闭合前必须重查/重转。
- **H 自能导数的附带尝试（Feynman 规范，协变模型，44 图，仅 1PI/MSbar）**：
  μ=mh 时 d(iΠ_H)/ds = -4.87690e-5 + 0.0286183 i（Re Π'_H≈2.9%），
  μ=mχ 时 = -4.87690e-5 + 0.772305 i；极点 0.0141573 i，与 μ 斜率自洽。
  这些只是无外腿反项组合的 1PI 有限部分；量级不足以单独抵消 −6.03，
  仍需完整 on-shell 组合。
- **正文记号问题（未改 main.tex）**：`main.tex` 第 39、51、382、386 行的
  “O(g²)” 中 g 在文中指 ψ 的 Yukawa 耦合 g≈4.49e-8；实际圈修正是
  O(e²/16π²)（SM 的 e, g2, λ 驱动），不是 O(g²)。建议改为
  O(e²/(16π²)) 或 O(α_EW)，并与 gχ 的阶数分开。

## 2026-12-17 15:xx：后续诊断 II——167 张 WFCorrection 不能直接相加

详见 `results/unclosed_followup_2_2026_12_17.md`。

- 用 `SumOver→3` 修好色因子后重转全部 208 图
  (`fc_lo_top{1..13}_sub_cf.wl`)，全部 `TID` 约化
  (`fc_lo_top{1..13}_reduced_cf.wl`)，并全部数值评估
  (`eval_all_loops_cf.log`)。41 张 1PI 子集（完整表块 1+4+6+7）复现旧结果。
- **关键**：其余 167 张按完整拓扑表是块
  {2,3,5,8,9,10,11,12,13}，**不是缺失的 1PI 顶点**，而是带外腿传播子
  分母的 WFCorrection：块 2,3,8,9,10,11,13（共 148 张）含在壳外腿极点
  `1/(k1^2-mh^2)`、`1/(k2^2-mh^2)` 或 `1/((k1+k2)^2-mchi^2)`；块 5 两张含
  非极点外腿分母；块 12 十七张约化恒零。`eval_all_loops_cf.log` 中块 2 的和
  就是 `-5.41e11 i/(k2^2-mh^2)`，块 13 分子可达 2.4e22。
  所以不能把 167 张在壳直接加到 41 张顶点上：它们应由 LSZ/场强和混合
  反项吸收。正确的 on-shell 对象是 **41 张 1PI 顶点 + 反项**。
- 新算的两点函数（Feynman 规范、协变模型）：
  - χ 自能：`d(iΠχ)/ds` 在 s=mχ² 为
    `-5.604e-13 - 1.0824e-11 i`（pole 0），可忽略。
  - H–χ 混合（10 图）：p²=mh² 时有限部分 ~1e-14（零）；p²=mχ² 时
    `1.765e8 -1.124e8 i`（μ=mχ），但混合角 ~1.8e-19，对振幅可忽略。
  - H 自能导数重列：μ=mh 时 `-4.877e-5+0.028618 i`（Re Π'_H≈2.9%），
    μ=mχ 时 `-4.877e-5+0.772305 i`（pole 0.014157 i）。
    外腿场强不足以抵消 −6.03；χ 自能和混合更不行。
- 结论：剩下的 −6.03 只能来自**算符/gχ 反项的有限部分（gχ 的匹配）**，
  或通过与其它规范依赖项相消。由于 `−gχ χ|DH|²` 是 dimension-5，
  `gχ=1/(M_Pl sqrt(6+1/ξ))` 的量子匹配未指定时，NLO 宽度的物理值本身
  不唯一。闭合 NLO 前必须先补这一条件。
- 新脚本：`convert_all_loops_cf.wl`、`reduce_all_loops_cf.wl`、
  `eval_all_loops_cf.wl`、`gen_convert_two_point_cov.wl`、
  `reduce_two_point_cov.wl`、`eval_two_point_cov.wl`；
  状态 JSON 新字段 `followup_2_diagnostics_2026_12_17`。
- 随后只改 `main.tex` 的措辞（数字未变）：把原 `O(g²)` 的 gauge-loop 说法改为
  `O(g_2²/16π²)` / one-loop electroweak，并在摘要、Benchmark conventions、
  §IV Revision note 与结论加入“dimension-5 的 gχ 需要 UV matching”说明。
  重编译 59 页；v3 gates 与 layout 19/0 通过。新 tex/pdf 哈希：
  `491dcfea...87e8d7` / `78089b28...b1fb27f`（全值见 `SESSION_HANDOFF.md` 文首
  与状态 JSON 的 `manuscript_wording_fix_2026_12_17`）。

## 2026-12-17 15:50：树级 χ→HH 归一化复核（16:00 已应用）

- 从 `eq:LkinH`（`Lkin=1/2(dχ)²+Ω^{-2}|DH|²`，`Ω=e^φ`,
  `dχ/dφ=M√(6+1/ξ)`）得 `Ω^{-2}=e^{-2χ/f}=1−2χ/f+...`，
  所以 `|DH|²` 的线性耦合为 `−(2/f)χ|DH|² = −2gχχ|DH|²`（`gχ=1/f`），
  不是主稿 Eq. (346) 写的 `−gχχ|DH|²`。单实分量顶点应为
  `2i gχ p1·p2`（不是 `i gχ p1·p2`），振幅是现值的 2 倍，总宽是 4 倍。
- 当前 `Γ=gχ²mχ³/(32π)=8.935 GeV` 应为
  `Γ=gχ²mχ³/(8π)=35.74 GeV`（用同一 mχ）。用 `chi_to_hh_check.py` 同一
  自洽迭代得到：`Γ=35.285 GeV, T_reh=5.01116e9, N=51.27796,
  λ0=6.38082e-8, mχ=3.17554e13, ns=0.962513, r=0.0040512,
  g=3.20447e-8, mψ=2.34205e10`。这正是修正后 active benchmark
  （旧 32π 点改存为 `superseded_wrong_32pi_point`）。
- `FeynRules ComputeWidths`/FeynArts 只验证了写入模型的
  `gchi=1/f` 自洽，查不出共形因子的 2；旧 `8π` 公式
  （`archive/v3_before_tree_factor4/main.tex`）其实一致。
- 这个因子 4 不改变 NLO 比值 `M1/M0`，因此不是 NLO 不闭合的原因；
  但它意味着 headline、v3 gates、表/图需要按正确 Γ 重算。**16:00 已应用**：
  main.tex 的 headline/表格 benchmark 行/推导段，`chi_to_hh_check.py`、
  `rematch_after_higgs.py`、v3 三个 gates、layout 审计和 README 全部
  改为 8π 分支；重编译 59 页，gates 全过、layout 19/0。
  新 tex SHA `ffff888c...948d`、PDF `b502c945...d1ae`（提交语言清理 + review_workspace→docs/v3 路径更新后最终编译）。
  注意全局数字替换曾误伤 Table 1 的 N=51 网格行（已恢复 r=0.00409,
  Hinf=1.61e13）。复现：`scripts/audit_tree_normalization.py` →
  `scripts/tree_normalization_recheck.json`；
  详情 `wolfram/results/tree_normalization_audit_2026_12_17.md`。
