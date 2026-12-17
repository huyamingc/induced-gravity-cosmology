# NLO 未完成项执行进度 I：单对数 RG 记账与 scheme 状态（2026-12-17）

本文件记录按以下优先级继续执行时的当前结果。所有数值仍是 Feynman 规范
1PI 子集的诊断，不是完整的规范不变 NLO 预测。

## 计划

1. 单对数/RG：从 41 图顶点和两点函数的 UV 极点、μ 斜率核对 RG 记账；
2. 明确 scheme：定义 MSbar/on-shell 混合 scheme 和 matching scale，
   写清哪些量是输入、哪些是预言；
3. 完整 LSZ/on-shell：41 图 + 场强/混合反项 + 算符反项，条件检查
   \(R_\xi\) 无关性；
4. 如果 3 不能完成，保持当前“树级 benchmark + NLO 未闭合”的保守正文。

## 1. 41 图顶点的单对数 RG 记账

数据来自 `wolfram/logs/eval_vertex41_muscan.log`，由
`scripts/single_log_rg_check.py` 解析（`scripts/single_log_rg_check.json`）：

| μ | finite part [GeV] | finite/M0 |
|---|---|---:|
| 125 GeV | \(-6.048261806\times10^7-4.985398672\times10^8 i\) | \(-5.890954+0.714688 i\) |
| \(m_\chi=3.189169\times10^{13}\) GeV | \(-6.048261806\times10^7-5.105243617\times10^8 i\) | \(-6.032568+0.714688 i\) |

UV 极点（与 μ 无关）为
\[
P=-2.2820858\times10^5\,i\ {\rm GeV},\qquad
2P=-4.5641716\times10^5\,i\ {\rm GeV}.
\]
而从 μ=mh 到 μ=mχ 的数值斜率为
\[
\frac{dF}{d\ln\mu}=-4.5629052\times10^5\,i\ {\rm GeV},
\]
与 \(2P\) 相差 0.028%（对数横坐标的舍入/有限差值）。因此 MSbar 的
pole–slope 记账闭合。

极点和树振幅之比
\[
\frac{P}{M_0}=-0.00269661,\qquad
\frac{g_2^2}{16\pi^2}=0.00266233,
\]
两者之比为 \(-1.0129\)。即 **41 图部分的单对数系数在数值上非常接近
\(-g_2^2/(16\pi^2)\)**。但这只是一个 Feynman 规范 1PI 子集的极点和
斜率；它包含外腿反常维度的混合，且没有 counterterm / 规范不变组合，
所以不能直接把它认作 dimension-5 算符的物理反常维度。

## 2. 两点函数极点的 RG 一致性

同样来自 `wolfram/logs/se_h_cov_deriv.log` 的 H 自能导数：

\[
P_H=0.0141573385\,i,\qquad 2P_H=0.0283146770\,i,
\]
\[
\frac{d(i\Pi_H)'}{d\ln\mu}\Big|_{125\to m_\chi}
=0.0283146770\,i,
\]
与 \(2P_H\) 一致到 \(10^{-11}\)。χ 自能导数（先前结果）
\(-5.604\times10^{-13}-1.0824\times10^{-11}i\)，极点为零，可忽略。

这说明顶点和 H 两点函数的 μ 依赖都满足同一套 MSbar pole–slope
关系；但要把二者组合成物理 on-shell 振幅，还必须知道外腿场强反项的
精确有限部分和算符（\(g_\chi\)）反项。

## 3. Scheme 状态

现在没有具体 UV 完成，也没有可计算的 matching 常数。可行的 EFT 方案
必须至少写明：

- **算符系数方案**：例如 \(g_\chi(\mu)\) 用 \(\overline{\rm MS}\)；
  或者定义 on-shell \(g_\chi^{\rm OS}\) 通过某个物理振幅。后者会把
  一圈修正吸收进 \(g_\chi^{\rm OS}\)，因此不能在不知道 UV matching 的
  情况下给出 \(g_\chi^{\rm OS}\) 数值；
- **SM 参数/场方案**：质量、外场和 gauge coupling 的方案；
- **matching scale \(\mu_0\)** 和 \(g_\chi(\mu_0)\) 的输入值；
- **μ 依赖**：在 41 图部分斜率约为
  \(d(\mathrm{Re}\,M_1/M_0)/d\ln\mu=-0.00539\)（这是 Feynman 规范、
  41 图子集的值）；完整算符的反常维度、以及 gauge-coupling running
  仍未包含在内；
- 必须明确：若没有 UV 完成，NLO 结果只是 \(g_\chi(\mu)\) 的参数化，
  不是唯一的绝对数值。

## 4. 尚未完成的 LSZ / Rξ 部分

当前可用输入：41 图 1PI 的有限部分与极点、H 自能导数、χ 自能导数、
H–χ 混合（在 H 极点为零、在 χ 极点混合角 ~1.8e-19）。缺少：

- 完整的 on-shell 场强反项和 H–Goldstone 混合（Feynman 规范下
  Goldstone 外腿的处理）；
- \(g_\chi\) 算符反项的有限部分和定义（scheme/matching）；
- 一般 \(R_\xi\) 下的完整 1PI + 反项，以及 ξ 独立性检查；
- 三体实辐射的完整相空间积分和光子质量的规范不变处理。

因此本轮没有产生新的“物理 NLO 宽度数值”；只确认了 RG 记账自洽，
并把剩余阻塞点写成明确的输入清单。

## 5. 有限反项量级的一个直接结论

在 on-shell 外场方案下，外腿场强反项的有限部分由
\(\mathrm{Re}\,\Pi'_H(m_h^2)\) 决定。现有结果为
\[
\mathrm{Re}\,\Pi'_H(m_h^2)\simeq-4.877\times10^{-5},
\qquad
\Pi'_\chi(m_\chi^2)\simeq-5.604\times10^{-13},
\]
H–χ 混合角 ~\(1.8\times10^{-19}\)，H–G0 混合由 CP 禁戒。也就是说，
有限的两点反项（在 on-shell 外场方案）相对于 41 图顶点的
\(\mathrm{Re}(M_1/M_0)\simeq-6.03\) 小至少五个量级，**不可能**把
−6.03 抵消。若最终 on-shell 顶点真的包含这个大有限项，它必须由
dimension-5 算符的有限反项 \(\delta g_\chi^{\rm fin}\) / UV matching
常数吸收；而该有限常数在只看低能 EFT 时是任意的。

所以当前最实际的结论是：**不是“还差一个已知的两点反项”，而是
“需要一个 UV matching 定义”**；在给出具体 UV 完成前，41 图的有限数
不能作为物理 NLO 预言。下一步若要继续，应选择 MSbar 方案算
\(g_\chi\) 的极点/反常维度（目前只有 Feynman 规范 41 图的 pole 数值
提示 \(P/M_0\simeq-g_2^2/(16\pi^2)\)），或指定一个具体 UV 模型做匹配。

## 6. 把 pole 分成“场强”与“算符”部分还缺什么

41 图顶点的极点比 \(P/M_0=-0.0026966\) 不能直接认作 \(\gamma_{O}\)：
- H 自能导数的极点 \(P_H=0.0141573\,i\)（去掉整体 i 后 0.0141573）
  比 \(P/M_0\) 大约 5.2 倍；两个 H 外腿的场强重整化显然可能占主要部分，
  但还需要正确的 \(Z_H\) 归一化和符号才能和顶点极点组合；
- χ 自能导数极点为零，H–χ 混合可忽略；
- 需要把 \(Z_H^{\overline{\rm MS}}\)（或 on-shell）从这两个量中一致地
  分离，才能剩下的给出 \(g_\chi\) 的算符反常维度；这一步尚未完成，
  不能把数值接近 \(-g_2^2/(16\pi^2)\) 当作证明。

下一轮的具体计算应是：核对 H 自能的 \(i\Pi\) 约定、从
\(d(i\Pi_H)/ds|_{1/\epsilon}\) 推出 \(Z_H\)，再把 41 图极点减去
两外腿场强贡献；只有在一般 \(R_\xi\) 下这个剩余量也与 ξ 无关时，
它才是可用的算符 anomalous dimension。

## 7. 重要审计发现：现有圈图模型缺少 \(\chi f\bar f\) 诱导弹克耦合

检查 `wolfram/models/chiSM.fr`：
\[
\mathcal L_{\rm tot}=\mathcal L_{\rm SM}+\mathcal L_\chi,\qquad
\mathcal L_\chi=\frac12(\partial\chi)^2-\frac12m_\chi^2\chi^2
-g_\chi\chi|D_\mu H|^2,
\]
文件中只有 `gchi` 与 \(H\) 的导数耦合，**没有任何 \(\chi\)-费米子耦合**。
在导出的 `SMchi_FA.gen/.mod` 中含 `S[100]` 且同时含费米子符号
`F[...]` 的顶点数为 0；`fc_lo_41_1pi_sub.wl` 中 `F[` 和 `U[` 计数也为 0
（41 图全是 scalar/gauge 圈）。

但主稿 Eq. (gchiff) 明确给出 surviving 的 SM 费米子残余耦合
\[
g_{\chi ff}\simeq\frac{m_f^{(0)}}{\MP\sqrt{6+1/\xi}},
\]
因而在完整 conformal-factor 理论中，一圈 \(\chi\to HH\) 还会有
\(\chi\to f\bar f\to HH\) 的费米子三角图（两个 Yukawa 顶点）。这些图
既不在 41 图 1PI 子集中，也不在现有 208 图列表中。因此在声称“完整
on-shell”之前，还必须把 \(\chi f\bar f\)（以及由 Higgs 场的
\(\Omega\)-依赖产生的其他残余耦合）加入模型并重算；现有 41 图只是
简化模型 \(\mathcal L_{\rm SM}-g_\chi\chi|DH|^2\) 的 1PI 部分。

这不改变树级 benchmark，也不改变 Sudakov LL 相消的 gauge 部分；
但它进一步说明把当前 41 图当作完整 NLO 是不够的。若要继续，必须先
决定是否扩展 FeynRules 模型（加入 \(\chi f\bar f\) 等）并重新生成
1PI 图，再谈 LSZ 与 \(R_\xi\) 检查。

### 7b. 若要补全模型：需要加入的 Ω 诱导项（清单）

从 Einstein-frame 的 SM Yukawa 形式
\[
y_f\Omega^{-2}\bar{\tilde\psi}\tilde\psi\tilde H
\]
（主稿 Eq. (Ysm)）可见，现有 `chiSM.fr` 只保留了
\(-g_\chi\chi|DH|^2\) 这一部分。完整线性-\(1/f\) 计算至少还应包括：

- \(\chi f\bar f\) 耦合（\(g_{\chi ff}\sim m_f/f\)）以及 \(\chi h f\bar f\) 类耦合；
- 把 \(H\) 场按 \(\tilde H=\Omega H\) 的定义正确规范化，避免把
  \(\chi\)-Higgs 导数混合项漏掉或重复计算；
- 由 \(\Omega^{-2}|DH|^2\) 展开出的高阶 \(\chi^n|DH|^2/f^n\) 项（若
  只保留 \(O(g_\chi)\) 的一圈，需要明确哪些阶是截断掉的高阶项）；
- 重新生成 FeynArts 顶点并检查费米子三角 1PI 图的数量与颜色因子
  （特别是顶部夸克圈）。

这一扩展是“完整 on-shell”能够成立的前置条件；在它完成前，
当前 41/208 图只适用于文中标注的 simplified model。

## 7d. 扩展模型的试建与图数结果（本轮新完成）

为避免只停在“缺耦合”的判断，我建立了一个 trial FeynRules 模型
`wolfram/models/chiSM_ff.fr`（生成脚本 `build_chimodel_ff.py`），
在原有简化模型上：

1. 把 Higgs 动能算符的系数按树级修正写成 `2*gchi`；
2. 加入线性 \(1/f\) 的 Yukawa 诱导项
   \[
   \mathcal L_{\chi\psi\psi}^{\rm trial}=-g_\chi\chi\,\mathcal L_{\rm Yukawa},
   \]
   即把 SM Yukawa 乘上 \((1-g_\chi\chi)\)，展开后给出
   \(\chi f\bar f\)、\(\chi h f\bar f\) 顶点。

用 FeynRules 成功 export 到 `SMchiFF_FA.{gen,mod,pars}`
（148 个候选顶点，143 个非零顶点；原模型为 130 个），
复制到 FeynArts Models 并 FAPatch 成功。

图数对比（`probe_chimodel_ff_diagrams.wl` / `dump_chimodel_ff_diags.wl`，
`count_ff_diagrams.py`）：

| 模型 | all one-loop particle graphs | noWF/1PI candidate particle graphs |
|---|---:|---:|
| 原 `SMchi_FA` | 208 | 41 |
| 新 `SMchiFF_FA` | **505** | **257** |

noWF 各块：新 `{188,5,32,32}` 对比原 `{26,5,5,5}`，额外 **216 张**；
新 noWF 文件里费米子场 `F[` 出现 594 次（原 41 图 0 次），确认新增
图含费米子圈。也就是说，真正完整的 1PI 顶点候选不是 41 张而是至少
257 张（且还要重新检查 1PI/外部腿分类）；我们之前的所有 41 图数字
只对应原 simplified model。下一步必须把这些新图转换、约化、评估，
并检查其中哪些属于真正的 1PI 顶点、哪些是外部腿 WFCorrection。

**注意**：trial 模型的 \((1-g_\chi\chi)\) 是线性 \(1/f\) 的近似，
严格的 \(\Omega^{-2}\) 与场重定义可能还给出更高阶项或 O(1) 系数差异；
在下游数值前应核对这一正规模糊性。这里的图数结果只证明“缺失图
数量巨大、需要纳入”，不把它们当成物理 NLO 结果。

### 7e. 257 张新图的转换/约化/数值结果（修正后）

已把全部 257 张 noWF 图：

1. 转换：`convert_ff_nowf.wl` → `fc_ff_top{1..4}_sub.wl`
   （188+5+32+32；颜色 SumOver 已先替换为 3）；
2. 约化：`reduce_ff_nowf.wl` → `fc_ff_top{1..4}_reduced.wl`；
3. 在 μ=mχ、Feynman 规范、物理运动学下数值评估：
   `eval_ff_nowf.wl`，log `eval_ff_nowf.log`。

**重要的评估顺序 bug**：第一次 evaluation 在读取/替换 reduced 文件之前就
`Install` 了 LoopTools；保存文件中的无条件 `B0` 因而解析到
LoopTools 的 `B0`，而 `Cases` 只匹配 FeynCalc 的 `B0`，导致 `pave=0`。
结果 pole 全为 0，有限部分也偏了（得出 1.678e6 i 的假贡献）。错误日志
保存在 `eval_ff_nowf_wrong_order.log`。修正为 **先 Get/replace，后
Install LoopTools** 后重算。以下为正确数字。

各块有限部分之和（GeV）：

| block | finite sum |
|---:|---:|
| 1 | \(-1.2356879\times10^8-9.5212090\times10^8 i\) |
| 2 | \(2.603556\times10^6-4.703712\times10^6 i\) |
| 3 | \(-3.2112064\times10^7 i\) |
| 4 | \(-3.2112064\times10^7 i\) |

总计
\[
M_1^{\rm new}=(-1.20965236\times10^8
-1.02104874\times10^9 i)\ {\rm GeV}.
\]
由于 trial 模型 Lchi 系数取为 \(2g_\chi\)，应与旧 41 图的两倍比较：
\[
2M_1^{\rm old}=(-1.20965236\times10^8
-1.02104874\times10^9 i)\ {\rm GeV}.
\]
差（新增 216 张图的总贡献）为
\[
\Delta M_1^{\rm ferm}
=(-1.37\times10^{-5}-1.3407\times10^{-3} i)\ {\rm GeV}.
\]
它非常小，且主要是一个 \(10^{-3}\) GeV 的虚部。

用新树 \(M_0^{\rm new}=2i\times8.462803\times10^7\) GeV 归一化：
\[
\frac{M_1^{\rm new}}{M_0^{\rm new}}
=-6.032568324797+0.714687773449 i,
\qquad 2\mathrm{Re}=-12.065136649594,
\]
与旧 41 图（乘 2）在 \(10^{-12}\) 相对精度内相同。新增费米子圈对 2Re
的相对改变为 **\(-1.3\times10^{-12}\)**（可忽略）。

- 所以费米子圈数值上可忽略；早先中介出现的 0.16% 结果是上述评估顺序
  bug 造成的假象，已撤回。
- 大 Sudakov 双对数与主要 RG 结构仍由 gauge 部分主导。
- 这只是 trial 模型、Feynman 规范、无 counterterm/on-shell 的有限部分；
  \((1-g_\chi\chi)\) 的线性截断/系数仍需用完整 \(\Omega^{-2}\) 变换确认。

汇总脚本/数据：`scripts/eval_ff_nowf_summary.py` →
`scripts/eval_ff_nowf_summary.json`。

## 10. 阶段总结（第 10 轮）：已完成与仍未完成

**已完成并有数值/门控验证：**

- 41 图 1PI 顶点的 MSbar pole–slope 记账：P=−2.2820858e5 i GeV，
  finite 的 μ 斜率与 2P 差 0.028%；P/M0≈−0.0026966（≈−1.013 g₂²/16π²）。
- H 自能导数 pole/slope 与 2P_H 一致到 1e−11；χ 自能可忽略。
- 树级因子 2 修正、基准重算与全部 v3 门控。
- Sudakov 双对数的发现与 inclusive eikonal 抵消验证（LL，1–2%）。
- 发现原 `chiSM` 圈图模型没有 χff；建 trial `chiSM_ff`（143 顶点），
  新 noWF 图 41→257；257 图全部 convert/reduce/eval（修正了评估顺序
  bug）；实际新增费米子圈贡献可忽略（相对 2Re 约 −1.3e−12）。
- 所有结果/纠正写入报告、状态 JSON、handoff 和主稿（主稿只加入安全且
  已确认的树级与 Sudakov LL 信息，全部 gates 通过）。

**仍未完成（不能越过）：**

1. **完整的 MSbar/on-shell 方案数值 matching**：还没有把 41/257 图的极点
   与外腿 Z 因子严格分离出 gauge-invariant 的算符 anomalous dimension；
   trial \(\chi f\bar f\) 的 \((1-g_\chi\chi)\) 系数还只是线性近似；
2. **完整 LSZ/on-shell 组合**：场强/混合/算符反项未全算；没有
   gauge-invariant 的 NLO 宽度；
3. **一般 \(R_\xi\) 的 ξ 独立性检查**：完全没做；
4. **具体 UV 完成/matching**：没有指定；因此 EFT NLO 有限部分不唯一。

**结论**：目前论文可安全坚持“树级修正 benchmark + 明确 NLO 未闭合”，
并附带简化模型下的 Sudakov LL 抵消检查。要再向前，必须先选定一个
UV 完成（或明确选定 MSbar 方案并接受 gχ(μ) 作为输入），然后完成
带反项的一般 Rξ 计算。没有这些外部输入，不能写出物理 NLO 数值。

### 7c. 缺失费米子圈的量级粗估（结论恢复）

最初粗估
\(\delta\mathcal M_{\rm fermion}/\mathcal M_{\rm tree}
\sim y_t^2/(16\pi^2)\,m_t/m_\chi\sim3\times10^{-14}\)。
修正评估顺序后，实际结果为相对 2Re 约 \(-1.3\times10^{-12}\)，
定性上支持“很小”；与粗估差约 40 倍，但同属可忽略量级。
早先声称因子 0.16% 的中介结果是 eval bug 造成的，已撤回。
完整模型形式上仍必须包括这些图（同时仍待核对 trial \((1-g_\chi\chi)\)
近似的 O(1) 系数）。
