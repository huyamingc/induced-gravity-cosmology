# 原稿 main.tex 与 v3（main_v3.tex）完整对比审计

日期：2026-12-16  
更新注（同日晚些时候）：本文件最初写于“仅摘要更新”的快照。随后
`main_v3.tex` 的 Conclusions 汇总条目也已更新到新基准；其正文表格、
§V/§IX/§X 多数数字仍为旧基准。下文的“结论也仍旧值”只在历史快照意义下成立。
第二次更新：Higgs 通道已改为自洽固定点（见推导 §20），当前主基准为
$N=51.27796$、$T_{\rm reh}=5.01116\times10^9$ GeV、$\Gamma=35.285$ GeV、
$g=3.20447\times10^{-8}$、$m_\psi=2.34205\times10^{10}$ GeV；本文旧值
37.8/5.188e9/51.289/3.15e-8/2.30e10 均被其取代。
原稿：`main.tex`，186150 bytes，1236 lines，工作区版本含未提交的
one-loop/tadpole 小节。  
v3：`main_v3.tex`，192452 bytes，58 页（原稿 57 页）。  
diff：`git diff --no-index -- main.tex main_v3.tex` → +132/−46 行、28 个 hunk。  
注：以下行号是原稿行号，除非另外说明。

## 一、总判断

v3 的修改可以分三层：

1. **明确应改的代数、符号、文献和自相矛盾处**：大约占改动的大头，方向合理，
   多数有直接计算或文本互校支持；应保留。
2. **新增的物理解读/估计**：Higgs 导数通道、isocurvature 估计、最小
   anomaly-free UV 模型、Floquet 检查。它们是 positive progress，但仍是
   leading-order/working results，不能当定稿结论。
3. **尚未完成的部分**：v3 只重写了摘要和前置工作说明，正文表格/§V/§IX/
   §X/结论仍是原 N=50、anomaly-channel 基准。v3 是“工作全文”，不是
   “可以投稿的最终版”。

所以回答“修改是否合理”：**技术性纠错合理；把新基准放进摘要/标题区作为
v3 目前的主结果是有条件合理；若把 v3 当成最终投稿版，还不合理，因为正文
未同步。** 继续优化当然是可能的，优先项见第六节。

## 二、改了什么（按主题）

### 1. 摘要与前置说明（主要变化）

原摘要：ξ=11.1 给 N=50、λ0=6.70e-8、r=.00425、n_s=.962，
anomaly T_reh≈1e9 映射到 N≈50.7，DM g≈1.5e-7、mψ≈1.1e11，
“reheating proceeds via anomaly”等。

v3 摘要改为：
- N≈51.3、λ0≈6.38e-8、n_s≈.9625、r≈.00405、Hinf≈1.60e13；
- Γχ→HH≈37.8 GeV、T_reh≈5.2e9 GeV；
- g≈3.15e-8、mψ≈2.30e10 GeV；
- 明确 provisional（leading tree-level、完整 O(g²)/3D preheating 未做）；
- 提 minimal anomaly-free U(1)_D completion；
- 删去“absolute normalization closed without homogeneous qualifier”和
  “anomaly-only”的绝对措辞。

v3 在 `\maketitle` 后加 `Working-version note (v3)`，明确：正文详细表格
及很多数字仍使用原 locked-N=50/anomaly-channel 基准，与摘要冲突处以
v3 摘要和 §IV Revision note 为准。**这句使 v3 诚实，但也明示它不是
一致定稿。**

### 2. §II 与 §III

- “without condensation there is no spacetime gravity”改为“有效
  Einstein–Hilbert 系数为零，经典弱耦合描述失效”。与 §VIII 的
  G_eff→∞ 一致。合理。
- 删除错误的 NLO n_s 式
  `n_s≈1−2/N−3/(2N²)`（它给 .9594，而 exact PS 给 .9616）；
  不再声称差 ≤3e−4。合理；表格/数值原已用 exact PS。
- 量子抖动比：6×10−6/√ε → 7.6×10−7/√ε（补上 2π）。算术正确。
- f_NL^local 符号由负改成正 `+5/12(1−ns)`，引 Planck IX 而非 VI。
  方向正确。

### 3. §IV 再加热（核心新内容）

- 插入 `Revision note: an additional tree-level channel`：Higgs 动能
  e^{-2φ}|DH|² 展开有 χ|DH|² 顶点；用未重标度 H 的规范归一化得
  Γχ→HH ≈ mχ³/[8π MPl²(6+1/ξ)] ≈ 37.8 GeV；
  对应 T_reh≈5.2e9 GeV、N≈51.3。
  说明四个实分量/纵向规范已由等价定理计入；剩余 O(g²) 修正。
- 说明 T_reh~5e9 时 T/mχ~2e−4，热相空间/热质量修正可忽略。
- 原文“reheating is driven solely by channel (iv)”、“anomaly-only”
  等改为 provisional；摘要改“can proceed ... derivative channel remains”。
- 加入 Floquet 预警及后续结论：
  Minkowski 谐振近似给宽频带 κ≈0.4–0.7，μ≈.13–.22mχ；
  但实际非对称振荡背景上逐窗口放大比 .56–1.25、无单调增长，不支持强共振。
- **注意：** 这是 leading-order。摘要已采用它的数值，而正文其它段落
  仍保留旧 g/N；所以本轮最重要的未完成工作是把整套 T_reh/N/g 链
  定稿。 

### 4. §V、§VII：Higgs 与暗物质

- 改变了“单场 → 无 isocurvature”的绝对说法，承认 Higgs 等曲率未算；
  用 \hat H=H/Ω 的随机平衡给出 order estimate
  ρ_H/(3MPl²Hinf²)≈6×10−14，远低于 Planck 百分比限制；明确不是完整
  多场计算。
- 改正 Higgs 动能共形归一化：
  未重标度 H 的动能 Ω^{-2}|D H|²；
  换为 tildeH=ΩH 时必须包括
  Ω^{-4}|D tildeH−tildeH ∂lnΩ|²，不能只有 1/2 e^{-2φ}|D tildeH|²。
- 加最小 anomaly-free U(1)_D→Z2ψ 构造：vectorlike Dirac ψ(电荷1) +
  charge-2 scalar σ；无 U(1)³、mixed-gravity、mixed-SM anomaly，Majorana
  被禁，Dirac 允许。明确这是 existence-level，不是完整宇宙学 UV 模型。
- 原来“we assume anomaly cancellation ... e.g. heavy fermions”改成 existence
  construction；改进合理。

### 5. §VI/§IX/§X/§XI：Δw、tadpole、c_T、过强措辞

- Δw_Ricci 从 ~(H0/mχ)^2 ~2e−111 改为 K/Vc ~(H0/mχ)^4/(6ΩΛξ) ~2.3e−223；
  2e−111 实为 potential offset δV/Vc ~7e−111。修正正确且重要。
- tadpole 后的旧位移 1e−111 改成 4.8e−23 的三处；Δα/α 从 ≤1e−110
  改 9.6e−23。正确。
- 删除 c_T 的 τ/Ω 速度修正句；F(φ)R 型 Einstein-frame 中 c_T=1 是
  对的。合理。
- 删“the only substantive open issue ...”“No fine-tuning is introduced”
  “all entries rigorous” 等过度自评句，改成较弱限定；方向合理。
- domain-wall 的“bias-potential elimination open”“nucleation not
  computed”旧句与后面“Z2 makes bias zero / no bounce”冲突，已清除并
  用 companion 结果统一（前提是 companion 的 bounce 算正确）。
- 删除没有判据的“five significant digits”句。

### 6. 文献

- Kuzmin–Rubakov: PRD 58 064002 → Phys. Atom. Nucl. 61, 1028 (1998)
  + arXiv:astro-ph/9709187。正确。
- 拆出 Planck 2018 IX (f_NL)、X (inflation/isocurvature)；原只给 VI。
- 删除 Markkanen 2018 被错用于 isocurvature 的引用。
- 新增 HuCompanion（in preparation）、Enqvist–Meriniemi–Nurmi。
- v3 引用/参考文献表 47 对等，无 missing/uncited；编译无 warning。

### 7. 新增文件/脚本/README

- 根 `main_v3.tex`、`main_v3.pdf`。
- `scripts/chi_to_hh_check.py`、`rematch_after_higgs.py`、
  `floquet_higgs_check.py`、`floquet_expanding_higgs.py`、`v3_verify.py`。
- 根 README 新增“V3 working revision (2026-12-16)”段，说明文件、命令、
  provenance 和未认证范围。
- 原始 `main.tex` 未改；原审计仍审计 main.tex。

## 三、哪些修改是明确合理的

| 改动 | 证据 | 评价 |
|---|---|---|
| Δw_Ricci 修正 | 代入 δφ=(H/mχ)²，K/Vc ∝(H/mχ)^4，数值 2.3e−223 | 必改，原式大 111 个数量级 |
| c_T 修正 | F(φ)R 在 EF 的张量作用量标准；共形保零锥 | 必改 |
| NLO n_s 式删除 | 原式 N=50 得 .9594 vs 精确 .9616 | 必改 |
| 量子抖动 2π | H/(2πMPl)=1.07e−6 | 小毛病，必改 |
| f_NL 符号 | 单场一致性关系 +5/12(1−ns) | 符号错，必改 |
| tadpole 后旧值 | 新 φmin=4.8e−23、Δα=9.6e−23 | 必改 |
| 文献错误 | 以上三处均为硬错误/误引 | 必改 |
| 过强自评/防御性 | “唯一 open issue”“无微调”等与文本自相矛盾 | 改写合理 |
| Higgs 动能归一化 | 直接由 g~=Ω²g 和 H~=ΩH 推 | 必须纠正，是隐藏错误 |
| 导数 χ→HH 顶角存在 | 从修正后的动能项展开 | 必须纳入；原稿漏项 |
| 最小 U(1)_D 构造 | vectorlike Dirac 的異常抵消 | 新正面结果；需完整化 |

## 四、哪些修改只是“合理但还未闭合”

1. **Γχ→HH≈37.8 GeV** 是树级、四实分量、无 O(g²) 规范/热场精算。
   这是量级正确，但足以作为摘要主基准吗？只有在最终补算后才可以。
2. **T_reh≈5.19e9 GeV、N≈51.29** 用的是与异常通道相同的瞬时再加热
   映射和线性 N(T) 插值；没有含膨胀 Floquet/backreaction。
3. **g≈3.15e−8、mψ≈2.3e10** 是用保存的 exact-homogeneous 谱在
   新 T 下的重匹配。脚本里 T 只进稀释因子，逻辑上自洽；但若 Higgs
   通道在 freeze-out 前修改背景（目前看 Γ 远晚于 Hinf，可能性低），
   仍需要重新积分。
4. **isocurvature 6e−14** 是随机平衡 order estimate，没有解多场方程、
   没有 thermalization transfer。
5. **UV U(1)_D 模型** 只过 anomaly；未做 Z′/σ 的宇宙学、质量、相变和
   kinetic-mixing 约束。
6. **Floquet 结论**：Minkowski 带被真实背景首轮检查压低；但初值、
   网格、backreaction 均未严格收敛。不能据此声称“共振被排除”。
7. **companion 结果**（frame factor、hard tadpole、bounce action）
   主稿仍无公开 arXiv；v3 只是引用 in preparation。审稿人无法复核。

## 五、v3 目前最大的内部不足

1. **摘要/正文两套基准并存（最重要）。** 摘要和 v3 note 用
   N=51.3/g=3.15e−8/T=5.2e9；正文表 1、§V、§IX、§X 和结论仍用
   N=50/50.7、g=1.5e−7、mψ=1.1e11。`Working-version note` 已声明，
   但最终投稿不能保留这种状态。
2. **§IV 新旧叙述并存**：旧的 anomaly-only 句子部分还在；v3 note
   说 provisional，后文某些段落仍把这些值当最终值。须整节重写。
3. **全部 provenance 仍是 main.tex 的 152 条 claims**；v3 的
   v3_verify 只检查摘要里 9 个字符串，远不是完整 claim 表。
4. **摘要已经写“leading reheating channel”，但完整 Γ 尚未定稿**。
   若 O(g²) 后 Γ 变化或另一通道竞争，整条 N/g 链会动。
5. **首页 Working-version note 不能出现在投稿版**；需要在 v4/final
   中删除并把相应说明移到内部文档。
6. **标题/核心定位仍是“common scalar origin/unified”**，审稿人关于
   ξ,λ0,g,Vc 全是拟合参数的批评没有被 v3 解决；这是逻辑定位问题，
   不是这一次算术修订能解决的。
7. **与 Starobinsky 的退化、CC 10^110、Jordan cutoff、3D lattice**
   均未解决；这些仍是“大问题”，不是编辑问题。
8. **旧文字中的数值、图表和 claim 未随新参数重生成**；例如
   Table 1、Table 2、figure 2 及许多派生量是旧 P50 网格，必须重新
   出图/审查。
9. **arXiv/companion 缺失**；审稿人会说 hardest results 不可复核。
10. **v3 的抽象词数/长度接近 250 词上限**，应最终检查 journal 格式。
11. 一些注释/派生文档路径在移动后仍可能指向 `review_workspace/`；
    README 的主指针已改，但内部文档是历史记录，不作为提交件。

## 六、还能怎么继续优化（按优先级）

### P0：把 v3 变成真正一致的稿件

1. 以 v3 新基准重新生成 Table 1（n_s/r 网格）、Table 2（T_reh 对
   g 的影响）、图 2 和所有依赖 N 的数字；或者明确把正文保留为
   “original anomaly benchmark”，摘要不要先改——两者选一，不能并存。
2. 全稿逐一同步 {N, λ0, Hinf, n_s, r, mχ, V0, g, mψ, λfs}；把旧值
   标为 old baseline，不当作当前结果。
3. §IV 从 channel 列表到 T_reh/N、§V 从 abundance、§IX/X/结论全部
   按新链重写；删除“anomaly-only”旧段落。
4. 将这些值登记成新的 claim（新 claims 表），更新 README 数据 provenance；
   再跑新的 v3 审计，不能只靠字符串断言。

### P1：把最关键的物理量算实

1. 完整 O(g²) gauge/thermal 修正；复核 four-real 分量是否是 leading；
2. 用新 T_reh 真正重新积分模方程（即使代码里 T 只进稀释，也应重跑
   检查）；
3. 含膨胀 Floquet/3D lattice 和 backreaction；
4. isocurvature 多场计算；
5. UV U(1)_D 模型的最小宇宙学检验（Z′质量、σ、kinetic mixing）。

### P2：最重要的“新意”问题

- 写一张参数性质表：input、fit、derived、prediction；把 “common
  origin” 改成不夸张的“single-sector realization”。
- 明确承认：在 fixed N，inflationary observables 与 Starobinsky
  近退化；唯一 non-degenerate relation 依赖 g，而 g 由 ΩDM 拟合——
  因此目前不是无参数预测理论。要变成真正的 prediction，需 UV
  关系固定 g 或 ξ，或找到一个新可观测。
- 讨论与 R² 的微小差异 O(1/ξ) 不构成判别；不要再把这当卖点。

### P3：定位未解决问题

- CC 10^110、Jordan cutoff、UV 争议：在正文以 limitations 出现，
  不作为可“推导”结果；若继续攻，需新增动力学，另成论文。
- 3D lattice：作为 future work，明确需要哪些输出量。

## 七、最终建议

- **把 v3 定位为 working draft；不要作为投稿版。** 它比原稿明显更正确，
  因为它修正了若干硬错误并加入了真正的新计算；但摘要跑在正文前，
  摘要承诺了尚未完全算实的 leading channel。
- 若问是否还能继续优化：**是**，且最大的优化不是再加更多推导，而是
  P0 的全稿一致化 + P1 的两个关键数值。
- 如果时间有限，可把 v3 回退为“摘要不改、只在 §IV Appendix 增加
  revision note”，这样正文自洽；或者完成 P0 后再让摘要引用新基准。
  目前这版不适合直接提交。
