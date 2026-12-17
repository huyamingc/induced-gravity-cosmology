# Inclusive 宽度中的 Sudakov 双对数：KLN 论证与待办（2026-12-17）

接 `sudakov_mscan_audit_2026_12_17.md`。本文不是数值 NLO 结果，是对
“41 图 1PI 实部里的大 ln²(mχ/mW) 是否进入 T_reh 所需总宽度”的论证。

## 1. 41 图里的双对数是什么

在排他双体振幅 χ→HH 中，41 图 1PI 子集的
Re(M1/M0) ≈ A ln²(mχ/mW) + B（A_比 ≈ −0.00864; 换成 g₂²/16π²
为 −3.24）。主导图为两 Goldstone + 一规范玻色子的三角圈。

这是**末态两条 Higgs 线之间的软/共线规范交换**：产生的是外腿 Sudakov
因子。它依赖末态粒子的弱同位旋/超荷，因而在不同通道的 1PI 子集里可以
不同（G+G− 的斜率比 hh 小 21%）。这类因子在“只观察 χ→HH 两体末态”
（或对额外 gauge 玻色子设 veto）时保留，使排他两体率被强烈压低。

## 2. 为什么总宽度可能没有这个双对数

总衰变宽度是 inclusive 的，由 χ 的两点函数虚部给出：
\[
\Gamma_\chi=\frac{1}{2m_\chi}\operatorname{Im}\Pi_\chi(m_\chi^2)
=\frac12\sum_f\int d\Pi_f\,|\mathcal M_{\chi\to f}|^2 .
\]
末态求和必须包含 χ→HH+W/Z/γ 以及任意多软规范玻色子。
两体虚修正中的 Sudakov 双对数来自虚规范玻色子交换；同样阶的实辐射
（软 eikonal 发射）给出相反的符号。对完全 inclusive 的末态求和，按
KLN/Bloch–Nordsieck（更直接地，按 S-矩阵幺正性）它们相消。

在 QED/标量 QED 的 eikonal 极限里可看到这一点：两体振幅的虚修正与
软光子辐射分别给出 \(\mp\) 同阶的 \(e^2\ln^2(E/\mu)\)；相加后只剩
非 Sudakov 的单对数与有限项。电弱情形下，规范玻色子质量 mW/mZ 代替
IR 截断，双对数变为 ln²(mχ/mW)，但 inclusive 抵消的结构不变。

这里的初态 χ 是 SU(2)×U(1) 单态（没有“初态不是 SU(2) 单态”的问题），
总宽度又是对全部末态求和、没有实验 veto，满足完全 inclusive 的条件。
这正是电弱 Sudakov 文献中“fully inclusive observables: real and
virtual cancel”的情形（例如
[SCET/EW Sudakov 报告](https://indico.desy.de/event/13503/contributions/13183/attachments/8902/10484/bauer_SCET2016.pdf)）。
相反，排他两体截面/分支比有 veto，Sudakov 对数会留下。

## 2b. 树级实辐射通道的 FeynArts 探测

用同一 `SMchi_FA` 模型做 0-loop `CreateTopologies[0,1->3]` 探测
（`wolfram/scripts/probe_real_emission.wl`，
`wolfram/logs/probe_real_emission.log`，InsertionLevel=Particles）：

| 末态 | 拓扑块数 | 粒子级图数 |
|---|---:|---:|
| hhZ, hhW, hhγ | 0 | 0 |
| h G0 Z | 4 | 6 |
| G+G− Z | 4 | 6 |
| G+G− γ | 3 | 5 |
| h G∓ W± | 4 | 6 |
| G0 G∓ W± | 4 | 5 |

要点：**排他的 hhV 树级振幅为零**，但规范玻色子可以伴随一个
doublet 分量转换：h↔G0（Z）、h↔G∓（W±）、G±↔G0（W±）、
G+G−↔Z/γ 等。也就是说，软规范辐射在 SU(2) doublet 的四个实分量之间
把初末态互换；Sudakov 双对数只会在“hh 排他”中留下，而在把
h、G0、G± 四个分量 inclusive 相加的总宽度中才有望抵消。
这正好与我们的树级总宽度是四个实分量之和这件事对应。
但要注意 hhV 本身为零，所以不能用“hh+软 V”直接做抵消；
必须是 h G0 Z / G+G− Z 等跨分量通道的和。

## 2c. χ→h G0 Z 的显式软极限

`tree_hg0z_conv.wl` 中 6 个树级振幅只有含
\((k_2+k_3)^2-m_h^2\) 与 \((k_1+k_3)^2-m_Z^2\) 分母的两项在
\(k_3\to0\) 时奇异。取 \(k_3^\mu/(k_i\!\cdot k_3)\) 主导项，得

\[
i\mathcal M_{\chi\to hG^0Z}^{\rm soft}
=\frac{g_\chi e}{2c_Ws_W}\,(k_1\!\cdot k_2)
\left[
\frac{k_2^\mu}{k_2\!\cdot k_3}
-\frac{k_1^\mu}{k_1\!\cdot k_3}
\right]\epsilon_\mu +O(k_3^0),
\qquad e/(2c_Ws_W)=g_2/(2c_W).
\]

其中 \(k_1,k_2\) 分别是末态 h 与 G0 的动量。非奇异的接触项和
\(1/(k_1+k_2)^2-m_Z^2\) 图在软极限只给次领先项。这个结构是标准的
软 eikonal 流（两外腿的差），说明用 “h G0 Z 等跨分量通道的实辐射”
检验 KLN 是结构上正确的。

对无质量极限 \(k_1,k_2\) 背对背、Z 质量作角/能量截断，这个流的
极化和角积分是标准结果：
\[
P_{\rm real}^{hG^0Z}
\simeq \frac{g_{\rm eff}^2}{4\pi^2}\ln^2\frac{m_\chi}{m_Z},
\qquad g_{\rm eff}=\frac{e}{2c_Ws_W}.
\]
数值上 \(g_{\rm eff}^2/(4\pi^2)\simeq3.47\times10^{-3}\)，约为
\(|2\mathrm{Re}(M_1/M_0)|_{\rm DL}=0.01728\) 的 20%。这只是
hh→hG0Z 一个通道；G+G−Z、G+G−γ、hG∓W±、G0G∓W± 等通道还有
相应贡献。要确认完整系数相消，需把所有这些通道的软极限按
SU(2)×U(1) 生成元求和并与虚拟 41 图系数比较；目前还没完成
这一求和。

## 2d. 全部实辐射通道求和：双对数相消的数值验证

从 FeynArts 转出的树级振幅软极限（`tree_*_conv.wl`）逐通道提取的
eikonal 耦合为：

| 通道 | 重数 | \(g_{\rm eff}\) |
|---|---:|---:|
| h G0 Z | 1 | \(e/(2c_Ws_W)\) |
| G+G− Z | 1 | \(e(c_W^2-s_W^2)/(2c_Ws_W)\) |
| G+G− γ | 1 | \(e\) |
| (h G− W+ + h G+ W−) | 2 | \(e/(2s_W)\) |
| (G0 G− W+ + G0 G+ W−) | 2 | \(e/(2s_W)\) |

平方并求和（`scripts/inclusive_eikonal_sum.py` /
`scripts/inclusive_eikonal_sum.json`）：
\[
\sum_{\rm ch} g_{\rm eff}^2
=0.6947360018
=2\left(g_2^2 C_F+g_1^2Y_H^2\right),
\qquad
C_F=\frac34,\quad Y_H=\frac12.
\]
用同一个电弱对数 \(L=\ln(m_\chi/m_Z)\) 时，实辐射的 LL 系数为
\[
\frac{\sum g_{\rm eff}^2}{4\pi^2}=0.01759787,
\]
而 41 图虚修正的宽度 LL 系数（`sudakov_mscan_audit_2026_12_17` 的拟合）为
\[
2A=0.01727321 .
\]
两者之比为 **1.0188**，相对差 1.9%。若 W 通道用 \(m_W\)、Z/γ 通道用
\(m_Z\) 的对数分别代入，则实辐射总 LL 项为 12.5088，虚修正总项为
12.3264（用 \(L_W^2\)），之比为 **1.0148**，差 1.5%。

因此，至少在 leading-double-log 精度上，**虚 41 图的大 Sudakov 双对数
与全部跨 doublet 分量的软实辐射相消**（1.9% 残差来自不同质量对数、
光子质量调节、次领先项和规范细节）。这支持 inclusive 总宽度不含该
\(\ln^2(m_\chi/m_W)\) 的结论；但这仍是 eikonal/LL 的求和，未做完整
三体相空间和规范不变紫外匹配。

## 3. 因此，对当前论文的含义（暂定）

- 不能把 41 图排他振幅的 \(\exp(A\ln^2)\) 直接乘到总宽度 35.3 GeV 上；
  那样会得到虚假的 \(10^{-6}\) 级压低。
- 若 inclusive 抵消成立（标准预期），T_reh 所用的总宽度中
  **没有**这个电弱 Sudakov 双对数；35.3 GeV 的树级 leading 值仍是
  reasonable leading estimate。Sudakov 只影响排他 HH 分支比/末态分布。
- 但“没有双对数”不等于“没有任何 NLO 效应”：可能仍有单对数
  （算符 anomalous dimension、耦合 RG）、有限匹配常数、以及
  scheme-dependent 项。这些才是 NLO 预测需要处理的。
- 若某个观测只测双体 HH、不加软辐射 veto，Sudakov 因子必须保留；
  那是一个不同于总宽度的观测量。

## 4. 待兑现的计算

上述是 KLN/幺正性论证；要在本模型严格兑现需：

1. 树级计算 χ→HH+V（V=W/Z/γ，及 Goldstone 等价通道）的软/共线极限，
   与 41 图虚修正比较 \(\ln^2(m_\chi/m_W)\) 系数；
2. 对全相空间积分（不是 eikonal 近似）并确认额外双对数确实相消；
   massive W/Z 的阈值效应可能留下单对数，需要显式给出；
3. 或用光学定理算 χ 两点的两圈虚部，直接得到 inclusive NLO 宽度。
   这是更干净但更重的路线。

在此之前，不能声称“Sudakov 已经把宽度压低几个数量级”，也不能声称
“NLO 已经解决”。
