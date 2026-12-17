# 未闭合一圈材料后续诊断 II：167 张 WFCorrection 不能直接当作顶点图相加

2026-12-17 15:xx，接 `unclosed_followup_2026_12_17.md`。树级 headline 不变；
以下全部仍是诊断，不是物理 NLO 结果。

## 0. 本轮新完成的底层工作

1. 修正了 `DropSumOver` 问题：对完整 208 图原始 FeynArts 振幅中的
   `SumOver[Index[Colour, 4], 3]` 显式替换为 3，重新做 `FCFAConvert`。
   新文件 `wolfram/results/fc_lo_top{1..13}_sub_cf.wl`；块 8–11 的表达式
   确实发生变化，块 1、4、6、7（即 41 张 1PI 子集）不受影响。
2. 把全部 208 张振幅 `DiracSimplify + TID(ToPaVe -> True)` 约化到
   A0/B0/C0：`fc_lo_top{1..13}_reduced_cf.wl`。总耗时约 100 s。
3. 在 μ=mχ、Feynman 规范、只做 MSbar 极点扣除、外部动量取
   `k1²=k2²=mh², 2k1·k2=mc²−2mh²` 下，对全部 208 张做数值评估
   （`eval_all_loops_cf.wl/log`）。
   作为校验，41 张 1PI 子集（完整表块 1+4+6+7 = 26+5+5+5）的和与
   之前的 `fc_lo_41_1pi_reduced.wl/.log` 结果一致。

## 1. 关键发现：其余 167 张几乎全是带外腿极点的 WFCorrection

全部 208 张按完整拓扑表分成 13 块；`ExcludeTopologies -> {WFCorrections}`
选中的 41 张 1PI 图是完整表的块 **1、4、6、7**。其余 9 块共 167 张：

| 块 | 张数 | 约化后出现的“外部”传播子分母 | 类型 |
|---:|---:|---|---|
| 2 | 5 | `1/(k2^2 - mh^2)` | H 外腿自能 |
| 3 | 5 | `1/(k1^2 - mh^2)` | H 外腿自能 |
| 5 | 2 | `1/((k1+k2)^2 - mh^2)`（非 h 极点） | 外腿型 |
| 8 | 22 | `1/(k2^2 - mh^2)`（另有 p=0 的因子） | H 外腿自能 |
| 9 | 39 | `1/(k2^2 - mh^2)` | H 外腿自能 |
| 10 | 22 | `1/(k1^2 - mh^2)` | H 外腿自能 |
| 11 | 39 | `1/(k1^2 - mh^2)` | H 外腿自能 |
| 12 | 17 | 无；约化后恒为零 | — |
| 13 | 16 | `1/((k1+k2)^2 - mchi^2)` 及一个 mh 分母 | χ 外腿自能 |

合计 167 = 148 张含**在壳外腿传播子极点**（块 2,3,8,9,10,11,13）+
2 张含非极点外腿分母（块 5）+ 17 张零（块 12）。

也就是说，这 167 张不是“缺失的 1PI 顶点图”，而是 **WF（external-leg
self-energy）修正**。在壳时它们的和并不有限：

- 块 2 的和是 `−5.41e11 i / (k2^2 − mh^2)`；块 3 是
  `−5.41e11 i / (k1^2 − mh^2)`；
- 块 13 的表达式带 `1/((k1+k2)^2 − mchi^2)`，其分子可达 `~2.4e22`。

因此“把 167 张 WFCorrection 直接加到 41 张 1PI 顶点上得到完整 on-shell 振幅”
这条路线不成立：在壳求和直接发散；它们应当通过 **LSZ 的场强重整化因子 /
反项**进入，而不是作为顶点图逐个相加。正确的 on-shell 对象是

```
renormalized 1PI 1PI vertex = 41 张 1PI 图 + 外腿场强/混合反项 + 算符/gchi 反项
```

（若用重整化外场，Z 因子吸收外腿自能；无需另加 167 张 WFCorrection。）
上一轮 handoff 的“下一步处理 167 张 WFCorrection”表述应据此改写。
这其实简化了真正需要算的有限顶点部分：只需 41 张 1PI 顶点 + 2 点反项。

## 2. 本轮新算的两个 2 点函数

### H–χ 混合

完整模型（协变量子化，Feynman 规范，1 loop，`Tadpoles` 排除，10 张图）：

| μ | p² | pole | finite |
|---|---:|---|---|
| mh | mh² | 0 | `+1.58e−14 i` |
| mh | mχ² | 0 | `1.765e8 + 2.839e9 i` |
| mχ | mh² | 0 | `−1.16e−14 i` |
| mχ | mχ² | 0 | `1.765e8 − 1.124e8 i` |

- 在 H 极点上为零（数值上到 1e−14），与“H–χ 混合 ∝ (p²−mh²)”相符。
- 在 χ 极点上很大（1.77e8 GeV），但和 mχ²∼1e27 GeV² 相比其混合角
  ∼Π_Hχ/(mχ²−mh²)∼1.8e−19；对 χ→HH 振幅的 LSZ 外腿修正可忽略。
  没有 H–Goldstone 混合（CP 我们已有）；其他混合由 Lorentz/电荷禁戒。

### χ 自能导数

8 张图，`d(iΠ_χ)/ds` 在 s=mχ²：

```
μ=125 GeV:  −5.604e−13 − 1.0824e−11 i
μ=mχ:       −5.604e−13 − 1.0824e−11 i
pole = 0
```

可以忽略。（χ 的外腿场强修正 ~1e−11。）

### H 自能导数（上一轮已给，重列）

44 张图，`d(iΠ_H)/ds` 在 s=mh²：

```
μ=mh:  −4.8769e−5 + 0.028618 i   (Im ≈ Re Π'_H ~ 2.9%)
μ=mχ:  −4.8769e−5 + 0.772305 i
pole:   0.014157 i, 与 μ 斜率 0.0283 一致
```

结论：χ 自能可忽略，H–χ 混合角可忽略；H 外腿场强在 μ=mh 时约 2.9%，
μ=mχ 时 77%。即使考虑后者也**不足以抵消 41 图 1PI 部分的 −6.03 实部**。
所以剩余的大数只能来自**算符/gchi 反项的有限部分（即 gchi 的匹配定义）**，
或说明 1PI 子集在 Feynman 规范中的大有限项在完整 on-shell 组合中还会
被其它规范依赖项抵消；单靠两个场强反项不够。

## 3. 对“如何闭合 NLO”的影响

- 不要直接对 167 张 WFCorrection 做在壳求和；它们带外腿极点，应由
  LSZ/场强反项处理。
- 需要明确 `gchi` 的 UV/on-shell 定义：算符
  `−gchi χ |DH|²` 是 dimension-5；其系数反项的有限部分和
  `gchi = 1/(M_Pl sqrt(6+1/ξ))` 的量子匹配条件决定了物理 NLO 宽度。
  在当前只给定经典 relation、没有 UV 匹配的稿子里，NLO 宽度并不是
  一个与方案无关的可预报量。这一点比“还差 167 张图”更根本。
- 在匹配条件明确后，on-shell 顶点修正只需 41 张 1PI 图 + 两点反项
  （H、χ 场强，H–χ 混合）+ 算符反项。上面的两点数已经提供了除算符
  反项外的必需输入。

## 4. 文件

- `scripts/convert_all_loops_cf.wl`、`scripts/reduce_all_loops_cf.wl`、
  `scripts/eval_all_loops_cf.wl` 及 logs：
  `logs/convert_all_loops_cf.log`、`logs/reduce_all_loops_cf.log`、
  `logs/eval_all_loops_cf.log`。
- 新结果：`results/fc_lo_top{1..13}_sub_cf.wl`、
  `results/fc_lo_top{1..13}_reduced_cf.wl`。
- 两点：`scripts/gen_convert_two_point_cov.wl`、`reduce_two_point_cov.wl`、
  `eval_two_point_cov.wl`；logs `two_point_*.log`；
  `results/se_chi_cov_*`、`se_hchi_cov_*`。
  H 自能：`gen_convert_h_selfenergy_cov.wl`、`reduce_se_h_cov.wl`、
  `eval_se_h_cov_deriv.wl`。
- 顶部状态：`results/chi_to_hh_one_loop_status.json` 的
  `followup_2_diagnostics_2026_12_17`。
