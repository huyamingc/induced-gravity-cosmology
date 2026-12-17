# 纯 EFT 路线下的 scheme 与单对数 RG 表述（2026-12-17）

本报告按用户选择的路线 B 编写：**不把没有 UV 完成的 NLO 有限部分当成
唯一预言**；而是把 EFT 能定义的 scheme、μ0 和 RG 依赖写清楚，并把
dimension-5 算符的 UV matching 明确列为限制。

## 1. EFT 拉氏量与算符约定

保留与 χ→HH 相关的 dimension-5 算符：

\[
\mathcal L_{\rm EFT}\supset \mathcal L_{\rm SM}
 -2g_\chi(\mu)\,\chi\,|D_\mu H|^2 ,
\]

这里采用了树级修正后的系数约定（\(\Omega^{-2}=e^{-2\chi/f}=
1-2\chi/f+\cdots\)，且 \(g_\chi=1/f\)，\(f=\MP\sqrt{6+1/\xi}\)）。
只保留单个算符 \(O_5=\chi|DH|^2\)（单算符截断；不包含与其他可能的
χ–SM dimension-5 算符的混合）。

若在完整 conformal-factor 理论中保留 SM Yukawa 诱导的费米子耦合，其
系数记作 \(g_{\chi ff}(\mu)\)，也是质量量纲零的耦合；在本方案中同样
用 \(\overline{\rm MS}\) 定义。费米子圈对 χ→HH 的数值贡献已单独算出，
在 Feynman 规范下占 2Re 修正的约 1e−12，可以忽略，但方案中仍把它按
\(\overline{\rm MS}\) 计。

## 2. 指定 scheme

采用混合 scheme：

1. **外场与质量：on-shell**。H、χ 的外场重整化由在壳两点的导数固定；
   物理质量 \(m_h,m_\chi\) 取 on-shell 值；H–χ 混合使用 on-shell
   条件（极点上消失；混合角 ~1e−19，可忽略）。
2. **\(g_\chi(\mu)\)：\(\overline{\rm MS}\)**。它的重整化常数只含
   1/ε 极点，不含有限常数。
3. **\(\chi f\bar f\) 系数：\(\overline{\rm MS}\)**。
4. **匹配尺度：\(\mu_0=m_\chi\)**；把 \(g_\chi(\mu_0)\) 作为 EFT 的输入。
   参考值
   \[
   g_\chi(m_\chi)=\frac{1}{\MP\sqrt{6+1/\xi}}
   =1.66413738\times10^{-19}\ {\rm GeV}^{-1}.
   \]
   数值可以在求解固定点时进一步迭代，但这是输入，不是 UV 完成的输出。
5. 其余 SM 参数按标准的 on-shell 质量/场与 \(\overline{\rm MS}\)
   耦合约定固定，并在任何 NLO 表达式中显式写出所用方案。

## 3. 一圈振幅与 matching 的分离

在 on-shell 外场下，令 \(M_0(g_\chi)=
-2g_\chi(\mu)(m_\chi^2-2m_h^2)\)。一圈重整化振幅可写成

\[
\mathcal M_{\chi\to HH}
=M_0(g_\chi(\mu))
+\mathcal M^{(1)}_{\rm 1PI,ren}(\mu)
+\Delta\mathcal M_{\rm UV-match},
\]

其中
\(\mathcal M^{(1)}_{\rm 1PI,ren}\) 包含：

- 一圈 1PI 图（在 simplified model 中为 41 张 gauge/Goldstone 图；
  trial 模型加诱导 Yukawa 后为 257 张 noWF 图）；
- 两外腿的 on-shell 场强/质量反项和 H–χ 混合反项（H 场强有限部分
  \(\mathrm{Re}\,\Pi'_H(m_h^2)\simeq-4.88\times10^{-5}\)；χ 项可忽略）；
- \(g_\chi\) 的 \(\overline{\rm MS}\) 极点反项。

**无法由低能 EFT 决定的是** \(g_\chi\) 的有限反项，即 matching 常数
\(\Delta\mathcal M_{\rm UV-match}\)。它必须在具体 UV 完成中从阈值
积分得到；没有它，NLO 有限部分可以随定义移动。因此本报告不给出
绝对 NLO 宽度，也不把它写进 headline。

## 4. 单对数 RG 方程

在单算符截断下，记

\[
\gamma_g(g_{\rm SM},\mu)\equiv
\frac{\mu}{g_\chi}\frac{dg_\chi}{d\mu}.
\]

解为

\[
g_\chi(\mu)=g_\chi(\mu_0)
\exp\!\left[\int_{\ln\mu_0}^{\ln\mu}\gamma_g\,d\ln\mu'\right],
\]

即一阶
\[
g_\chi(\mu)=g_\chi(\mu_0)
\left[1+\gamma_g^{(1)}\ln\frac{\mu}{\mu_0}+\cdots\right].
\]
在独立于 μ 的树级运动学因子下，树级振幅
\(\propto g_\chi(\mu)\)，所以单对数 RG 改进就是把
\(g_\chi(\mu_0)\) 换成上述 running 的 \(g_\chi(\mu)\)，并取
\(\mu=\mu_0=m_\chi\) 以避免大对数。截面/宽度是振幅模方，因此
\[
\Gamma(\mu)\propto g_\chi(\mu)^2
=g_\chi(\mu_0)^2
\exp\!\left[2\int_{\ln\mu_0}^{\ln\mu}\gamma_g\,d\ln\mu'\right].
\]

**关于 γg 的数值**：从 Feynman 规范 41 图 1PI 有
\[
\frac{d}{d\ln\mu}\mathrm{Re}\frac{M_1}{M_0}
=-0.00539172,\qquad
\frac{P}{M_0}=-0.00269661
\]
（`scripts/single_log_rg_check.json`）。这个斜率包含了外腿场强和
规范依赖的贡献，**不是**已经证明的 gauge-invariant 算符 anomalous
dimension。它的量级表明单对数 RG 效应约为百分之一；
但真正的 γg 必须由完整 LSZ/反项组合并在一般 Rξ 下验证后才能给出。
本报告不把这个数值当作最终 γg。

## 5. 纯 EFT 下能预报什么、不能预报什么

- **能预报**：给定 \(g_\chi(\mu_0)\) 后，树级振幅/宽度；以及（若 γg
  最终算定）其单对数 RG 演化与 μ 依赖。
- **不能预报**：没有 UV 完成时，NLO 的有限 matching 常数，因而绝对
  NLO 宽度。把 \(g_\chi(\mu_0)\) 当输入时，NLO 结果只能参数化地写成
  \(g_\chi(\mu_0)\) 的函数；任何“唯一的 NLO 数值”都需要额外 UV 假设。
- 目前主稿因此只使用树级 benchmark，并写明 NLO 未闭合；Sudakov LL
  抵消也只在 simplified model 的 gauge sector 中验证。

## 6. 还需的 Rξ/LSZ 检查

要完成 scheme 而不仅是本文件的形式定义，仍需：

1. 在一般 \(R_\xi\) 下计算全部 1PI 图与反项，验证完整 on-shell 振幅
   与 ξ 无关；
2. 从 H/χ 两点函数一致地推出 on-shell 场强反项，并检查 H–Goldstone
   混合在 Rξ 下的贡献；
3. 从单圈顶点极点中分离出 gauge-invariant 的 γg；
4. 用完整 Rξ 结果决定 γg 与有限 matching 的区分，避免将
   Feynman 规范 41 图的 partial pole 误认为 γg。

这四项都尚未完成；本文件只完成了 EFT scheme 的明确表述、μ0 取值、
RG 方程形式和 UV matching 限制的说明。

## 7. 一般 Rξ 的首次尝试：ξ=2 的 41 图结果

额外尝试：用 FeynArts 的 `GaugeRules -> {_FAGaugeXi -> 2}` 重新生成
41 张 noWF 图（`probe_xi_vertex.wl`），转换（`convert_xi2_41.wl`）、
约化（`reduce_xi2_41.wl`）、数值评估（`eval_xi2_41.wl`）。结果
（`scripts/xi_gauge_compare.py` → `scripts/xi_gauge_compare.json`）：

| | ξ=1（Feynman） | ξ=2 |
|---|---:|---:|
| 41 图 finite 总和 [GeV] | \((-6.0483\times10^7-5.1052\times10^8 i)\) | \((1.7338\times10^{13}-1.3980\times10^{13} i)\) |
| \(M_1/M_0\) | \(-6.0326+0.7147 i\) | \(-1.652\times10^5-2.049\times10^5 i\) |
| \(2\mathrm{Re}\) | \(-12.065\) | \(-3.30\times10^5\) |
| 最大单图 | \(1.88\times10^8\) | \(1.00\times10^{13}\) |

结论：**41 图 1PI 子集本身强烈依赖 ξ**，ξ=2 时大了约 12 个量级。这与
“没有外腿场强/混合/算符反项和完整 LSZ 组合时，1PI 子集不具规范不变性”
的预期一致。这个计算结果**不是**完整振幅的 ξ 独立校验，也不能用它来
宣称规范不变性已经通过；它只证明现有 41 图数值没有物理意义，以及
下一步必须把 ξ=2 的 41 图与外腿反项、UV matching 常数完整组合。
完整 Rξ 检查仍未完成。

本报告只完成了 EFT scheme 的明确表述、μ0 取值、RG 方程形式、
UV matching 限制的说明，以及上述 ξ=2 的局部尝试。
