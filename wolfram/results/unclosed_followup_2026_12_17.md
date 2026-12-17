# 未闭合一圈材料的后续诊断（2026-12-17）

本文件是 `SESSION_HANDOFF.md` 与 `wolfram/results/chi_to_hh_one_loop_status.json`
的补充，不是 NLO 结果。树级 headline 不变；文中的圈图数字全部是**规范依赖的
部分振幅**，不能用于更新固定点或正文。

## 0. 一句话结论

NLO 没有因为本轮工作闭合。但把“没合上的部分”当成数据来审视，可以确认或新找出
以下几点结构性问题；其中第 2 条是本轮新算的三个终态通道对比。

## 1. 已排除的怀疑：41 张确实是 1PI；MSbar 极点与 μ 依赖自洽

- 实际被 `ExcludeTopologies -> {WFCorrections}` 选中的四个骨架为：1 个三角拓扑
  （26 张粒子级图）+ 3 个 bubble 顶点拓扑（各 5 张，共 5+5+5）。
  用对圈传播子多重图做桥检测：**41 张全部 1PI**，没有混入完整拓扑表前四块中的
  单内线可约骨架。不能把这当作“分类错误”攻击。
  证据：`wolfram/results/unclosed_consistency_audit.json`，
  脚本 `wolfram/scripts/audit_unclosed_issues.py`。
- `eval_vertex41_muscan.log` 中 μ 从 125 GeV 扫到 10 mχ：
  `d Re finite/d ln μ = 0`，`d Im finite/d ln μ = -4.563e5 GeV`；而极点
  `P = -2.2820975e5 i GeV`，`2P = -4.564195e5 i GeV`，二者在 0.03% 内一致。
  所以 MSbar 的记账没有明显数值错误。
- 大修正几乎全在 **实部**：`M1/M0 = -6.032568 + 0.714688 i`，μ 变的是虚部
  （相对变化 2.6%）。**16:20 更正**：这只是说实部没有明显的 ln μ 依赖；
  把 mW,mZ 一起缩放时实部按 ln²(mχ/mW) 变化（A≈−3.24 g₂²/16π²），
  是电弱 Sudakov 双对数，不是常数。见
  `sudakov_mscan_audit_2026_12_17.md`；因此 Sudakov/RG 重求和是
  必要方向，不能凭 μ 扫描排除。

## 2. 新算：三个标量终态通道的 1PI 有限部分并不相同

同一个 Feynman 规范、协变量子化模型、只取 1PI、MSbar 极点扣除、μ=mχ 下，
补算了 `chi -> G0 G0` 与 `chi -> G+ G-`（`chi -> hh` 为已有的 41 图结果）：

| 通道 | 图数 (1PI) | 非零有限部分图数 | M1/M0 | 2 Re(M1/M0) |
|---|---:|---:|---|---:|
| hh | 41 | 13 | -6.032568 + 0.714688 i | -12.065137 |
| G0G0 | 25 | 13 | -6.024748 + 0.714688 i | -12.049495 |
| G+G- | 70 (41 1PI) | 16 | -6.616994 + 0.749973 i | -13.233988 |

- G0G0 和 hh 很接近（差 0.13%）；但 G+G- 与 hh 差约 10%。
- 注意 G+G− 的 `ExcludeTopologies -> {WFCorrections}` 选择集有 70 张图，
  其中前 4 块（24+5+6+6=41 张）是 1PI，第 5 块 29 张含单内线桥（外加一个
  自环）。我核对了这 29 张的有限部分全为零，所以 70 张总和与 41 张 1PI
  子集总和逐位相同；表中 G+G− 的有效部分是 41 张 1PI 图。
  （拓扑检查见 `channel_universality_audit.json` 的 `topology_1PI_check`。）
- 树级四个实分量的相空间权重是 `hh: G0G0: G+G- = 1/2 : 1/2 : 1`
  （G+G- 是不同粒子，无全同因子），所以总宽度的加权 2Re 是
  `(δ_hh + δ_G0 + 2 δ_GG)/4 = -12.645652`，比单用 hh 的 `-12.065137`
  相对差 **4.8%**。
- 这说明“树级四个实分量相等”并不能自动提升到一圈：把 41 图 hh 的修正因子
  直接乘到树级总宽度上，在 1PI 层面就不成立。真正的 NLO 必须对
  `hh + G0G0 + G+G-`（等价地 hh、ZZ_L、WW_L）做 inclusive 组合，并且
  任何单通道数本身仍是规范依赖的。
- 注意：这里仍是“只取 1PI、丢掉极点、没有反项/外腿/其它 167 图”的同一
  不完整约定，不是物理 NLO。数字只用来说明通道不等价。

相关文件：
`wolfram/results/channel_universality_audit.json` / `.md`；
脚本 `audit_channel_universality.py`、
`gen_channel_g0g0_1pi.wl`、`reduce_g0g0_1pi.wl`、`eval_g0g0_1pi.wl`、
`gen_channel_gpgn_1pi_v2.wl`、`reduce_gpgn_1pi_v2.wl`、`eval_gpgn_1pi_v2.wl`；
日志 `g0g0_gen.log`、`g0g0_reduce.log`、`g0g0_eval.log`、
`gpgn_gen_v2.log`、`gpgn_reduce_v2.log`、`gpgn_eval_v2.log`。

## 3. Unitary 12 图：数值“稳定”掩盖了 10^15 量级相消

- `eval_unitary_per_amp.log` 中 i=3,4,5,7,8 的单图有限部分为
  ±1e28 GeV 量级，最大 |finite| = 5.83e28 GeV；
  而最终报告的总和是 -4.2257e12 + 7.6337e12 i GeV（|sum| ≈ 8.7e12 GeV）。
  最大单图 / 总和 ≈ 6.7e15。
- 把日志里打印的 17 位浮点单图值直接相加，只能得到受 double 舍入支配的
  ~1e13–4e13 GeV 量级（我的审计里是 -1.76e13 + 4.40e13 i GeV），
  与 50 位精度重算的“最终值”不一致一点也不奇怪：这正说明总和是 10^28 项
  相消 16 位以后剩下的尾数。
- 因此“50 位算术下稳定”只能证明按那个符号处理流程可复现，**不能**证明
  unitary 12 图的 1PI 部分有物理意义，也不能用“Feynman −6 vs unitary 9e4”
  的差当作任何 Sudakov/新物理信号。ξ→∞ 与丢掉 167 图/反项的先后次序本身
  就是非交换的。

## 4. 完整 208 图的转换里有一个待修的颜色因子陷阱

- `convert_all_loops.log` 在拓扑块 8、9、10 报
  `FCFAConvert::sumOverWarn`（后面被 `General::stop` 压掉；按块统计，块
  8,9,10,11,12 中分别有 6,18,6,18,6 个 SumOver，共 54 个）。原始
  `smchi_diags1_feynamp.wl` 中的这些
  `SumOver[Index[Colour, 4], 3]`（夸克/色荷圈）被
  `convert_all_loops.wl` 的 `DropSumOver -> True` 直接扔掉（可能丢掉 N_c=3）。
- 本轮 G+G- 通道也出现同样 12 个 SumOver。我把它们显式替换为 3 后重做转换、
  约化、数值评估：逐图有限部分与 DropSumOver 版本**完全相同**——这批色求和
  的费米子圈约化为 0，因此第 2 节的 G+G- 数字不受影响。
- 但这不代表未来的 167 图安全：topology 块 8–12 的已存 `fc_lo_top*_sub.wl`
  仍缺这层检查，若直接拿来闭合 on-shell 组合，可能悄悄漏掉非零的 N_c 倍数。
  必须在做完整求和之前先改成保留色求和（或在原始 FeynArts 振幅中显式
  替换 SumOver 为 3）并重跑。

## 5. 正文里的 “O(g^2)” 记号问题

- `main.tex` 第 39、51、382、386 行把未算的圈修正写成 `\mathcal O(g^2)`
  或 “O(g^2) gauge/thermal correction”。但正文中 `g` 是 ψ 的 Yukawa 耦合
  （`m_psi = g PhiV`，g ≈ 4.49e-8，见 Eq. eq:mpsi 附近）；这些圈图由
  SM 的 e、g_2、λ（以及可能的 y_t）驱动，树级振幅只有一份 gχ，
  所以相对修正是 O(e²/(16π²)) 量级，不是 O(g²)，更不是 O(gχ²)。
- 这个记号会让读者误以为修正像 g² ≈ 2e-15 一样可忽略；而实际上
  Feynman 规范的 1PI 有限部分达到 O(1)–O(10)（虽然很可能是规范赝象）。
  建议至少写成 `\mathcal O(e^2/(16\pi^2))` 或 `\mathcal O(\alpha_{\rm EW})`，
  并与 gχ 的阶数分开说明。**本轮没有改 main.tex。**

## 6. 附带尝试：协变模型的 H 自能导数

用同一 Feynman 规范、协变量子化模型，把 H 自能的 44 张图（`Tadpoles` 已排除）
重新转换、约化并求 `d(iΠ_H)/ds`（脚本 `gen_convert_h_selfenergy_cov.wl`,
`reduce_se_h_cov.wl`, `eval_se_h_cov_deriv.wl`）：

- μ = mh = 125 GeV：`d(iΠ_H)/ds = -4.87690e-5 + 0.0286183 i`
  → 对应 Re Π'_H ≈ 2.9%（因子号约定，取有限虚部）。
- μ = mχ：`d(iΠ_H)/ds = -4.87690e-5 + 0.772305 i`
  （增量就是 MSbar 的 ln μ 项；极点 0.0141573 i，2P ≈ 0.0283146 与斜率一致）。
- 这只是 1PI 自能的有限部分，**不是**完整的 on-shell 场强/质量反项组合；
  μ=mh 的 ~3% 量级（即使取 μ=mχ 的 0.77）也不足以单独抵消 41 图顶点的
  −6.03 实部。它说明“47 图外腿修正能把大常数完全抵消”目前没有证据；
  要么剩余 167 图/反项给出抵消，要么一圈微扰在这个通道真的失效。

## 7. 下一步的优先级（不改变原 handoff 的总体判断）

1. 先修 `DropSumOver`（至少确认所有非零色荷图都保留 N_c；可逐个对比
   raw vs converted 的场点/颜色结构）。
2. 在保留 167 图、反项与 on-shell 组合之前，不要再对 41 / G0G0 / G+G- 的
   任意组合做“相加得到物理修正”的尝试。
3. 若继续做 on-shell：H、χ 自能（含导数）与 H–G0 混合要用同一方案；
   明确 gχ 与算符的 UV/on-shell 定义；检查 Ward 恒等式/规范参数独立性。
4. 正文层先改 `O(g^2)` 的记号（待作者确认，不在本轮改动）。
