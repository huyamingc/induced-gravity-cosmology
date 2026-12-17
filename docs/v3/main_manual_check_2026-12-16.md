# 主稿人工通读检查（不使用技能流水线）

日期：2026-12-16  
对象：工作区中的 `main.tex`（含未提交的 one-loop vacuum energy 小节，1236 行）  
范围：通读正文与附录；核对关键公式的代数与数量级；抽查参考文献元数据；
运行快速审计（`verify_numerics.py` 152/0、`consistency_checks.py` 93/0、
`audit_tex_numbers.py` 443 magnitudes/0 untraced、`audit_readme_numbers.py`）。
**没有重跑约 20–25 分钟的完整 `run_all.py`，也没有独立重写全部数值脚本。**
以下行号按检查时的工作区文件。

## 总体判断

主稿的骨架、主要数值链和大多数限制说明相当扎实，不是“大面积幻觉”。
但有几处**会动摇定量结论的遗漏或公式错误**，以及一批在加入 tadpole 小节后
没有同步的旧文字。建议按下面的 A 类先处理，再考虑投稿/重投。

---

## A. 高优先级：可能改变定量结论

### A1. 遗漏了 $\chi\to HH$ 的树级 Higgs 动能耦合通道

正文说再加热由 conformal anomaly 主导（§IV，约 L356–L358、L386、L1008），
“通道 (iv) alone”。但正文自己给出的

\[
\mathcal L_{\rm kin}=\frac12(\partial\chi)^2+\frac12e^{-2\varphi}|D_\mu\tilde H|^2,
\qquad \varphi=\frac{\chi}{M_{\rm Pl}\sqrt{6+1/\xi}},
\]

在 $\chi=0$ 展开为

\[
\mathcal L_{\rm kin}\supset-\frac{\chi}{M_{\rm Pl}\sqrt{6+1/\xi}}
(\partial_\mu\tilde H)^\dagger(\partial^\mu\tilde H)
\cdots .
\]

这是**树级三次顶角** $\chi HH$（High-temperature Higgs 场没有 VEV 也不妨碍；
它是一个场算符三次项）。它会给出 $\chi\to HH$（以及规范/Goldstone 相应通道）的
树级衰变率。按量级
\[
\Gamma_{\chi\to HH}\sim
\frac{m_\chi^3}{16\pi M_{\rm Pl}^2(6+1/\xi)}
\times(\text{相空间因子})
\sim \mathcal O(1\text{--}10)\,{\rm GeV}
\]
（粗估），比正文用的 $\Gamma_{\rm anom}\sim\mathcal O(0.1)$ GeV 大 1–2 个数量级。
必须实际算这个通道再决定再加热温度。

如果它确实非零且更大，$T_{\rm reh}$、$N$ 匹配、$n_s/r$ 的“primary point”和
暗物质 $g$ 的匹配点都会移动；“solely conformal anomaly”不成立。
至少要在文中说明为什么该顶角可忽略或相消。

### A2. $\Delta w_{\rm Ricci}$ 的公式/数量级有 111 个数量级的问题

L1085–L1090 定义
\[
\Delta w_{\rm Ricci}\equiv \frac{K}{V_c},\qquad
K\sim\frac12(\delta\Phi H_0)^2.
\]
用正文自己的 $\delta\Phi/\Phi_V\sim (H_0/m_\chi)^2\sim10^{-111}$ 代入，
并用 $V_c=3\Omega_\Lambda H_0^2 M_{\rm Pl}^2$：
\[
\frac{K}{V_c}\sim \frac{\Phi_V^2H_0^2(H_0/m_\chi)^4}{6\Omega_\Lambda H_0^2 M_{\rm Pl}^2}
=\frac{1}{6\Omega_\Lambda\xi}\left(\frac{H_0}{m_\chi}\right)^4
\simeq 2\times10^{-223},
\]
不是 L1087 写的 $2\times10^{-111}$。

$2\times10^{-111}$ 实际对应的是**势能偏移**
$\frac12V''(\delta\varphi)^2/V_c\sim(H_0/m_\chi)^2$ 的量级，
不是 $K/V_c$。若作者想估计的是势能项，应写成 $\delta\rho_{\rm pot}/V_c$ 一类，
不要与 $w$ 的偏差混同。结论“远低于灵敏度”仍成立（甚至更强），但
L537、L1087、L1119 的数值和推导要统一重写。

### A3. 张量速度：L302 与 L872 自相矛盾，且 L872 的物理错误

- L302 正确地说：Einstein frame 中张量扇区是标准 GR，$c_T=1$。
- L872 却说 inflation 期间时间变化的 conformal factor 可以修正
  $c_T$，$\delta c_T/c\sim\dot\Omega/(H\Omega)=\mathcal O(\epsilon)\le10^{-2}$。

对于 $F(\phi)R$ 型标量张量理论，Einstein frame 的张量作用就是
$\frac{M_{\rm Pl}^2}{8}(\partial h_{ij})^2$；共形变换保零锥，Jordan frame
的物理光速也是 $c$。没有 $\dot\Omega/(H\Omega)$ 的速度修正。应删除该句
（“does not propagate to LIGO frequencies”的解释也不对：若真有
速度修正，影响的是原初张量谱，不是先传到 LIGO）。

### A4. 加入 tadpole 后残留的旧数值（同一稿内自相矛盾）

新 §VI one-loop 给出 $\varphi_{\min}\simeq4.8\times10^{-23}$、
$|\Delta\alpha/\alpha|\simeq9.6\times10^{-23}$（六阶低于灵敏度）；
但以下位置仍按旧的 $\delta\Phi/\Phi_V\sim10^{-111}$ 写：

- **L836（§X 可检验性第 9 条）**：仍写
  $\Delta\alpha/\alpha\le10^{-110}$ 且 $>90$ 阶低于灵敏度。
  这是最显眼的漏改；应改成 $9.6\times10^{-23}$（约 5–6 阶低于灵敏度）。
- **L390**：Mathieu 分析用 $\delta\Phi/\Phi_V\sim10^{-111}$。
  实际总位移应使用 $4.8\times10^{-23}$；结论（共振可忽略）可能仍成立，
  但数值要重算。
- **L659**：$W/Z$ 质量恢复的“残余位移 $\sim10^{-111}$”同样应更新。
- 此外 L866 已正确使用 tadpole，L537/L1087/L1119 的问题见 A2。

改完后建议全文搜索 `10^{-111}` 并逐处判断是“Ricci 分量”还是“总位移”。

### A5. NLO $n_s$ 公式与“差 ≤3×10^-4”的数值主张不符

L304–L309 写出
\[
n_s\simeq1-\frac2N-\frac{3}{2N^2}+\mathcal O(N^{-3})
\]
并说该 NLO 公式与 exact potential slow-roll 在 $\xi=11.1,N=50$
相差不超过 $3\times10^{-4}$。
把 $N=50$ 代入右边得 $0.9594$；正文自己的 exact 值是 $0.9616$，
差 $2.18\times10^{-3}$，约大 7 倍。
在 Starobinsky 极限 $\beta=\sqrt{2/3}$ 代同样差约 $2.2\times10^{-3}$。
因此：要么显示的 NLO 公式/系数不是作者实际用的（$\beta$ 依赖项没写），
要么数值主张写错。建议删掉这个 NLO 式子，或给出实际使用的
检验过的 general-$\beta$ 展开；表格反正用的是 exact PS。

### A6. “companion publication”没有文献条目；新结果不可核验

L558–L560 与 L864 的 $10^{102}$ tuning、$(6\xi+1)^2$、
硬 tadpole、tunnelling 结论都依靠“companion publication”，
但 thebibliography 44 条中没有它，正文也没有 arXiv 号、题名或作者。
“in companion publication”不能算引用。
应给出完整引用/arXiv，或明确标 in preparation 并附上可复核的推导
（至少给出所用重整化方案和单圈公式）。
在此之前，审稿人会把新 §VI 当成未经同行评审的断言。
另外 L612–L614 的“cancellation of the hard tadpole to roughly five significant
digits”没有给出判据：按 Δα/α 它已低于当前限（无需抵消）；
按 $V_c$ 的量级它需要约 $10^{67}$ 的抵消。请补充说明该“5 位”从何而来。

---

## B. 中优先级：论证、引用与叙述

### B1. “单场所以没有 isocurvature”与后文冲突

L302 说“没有熵/isocurvature 模，因为单场 $\Phi$ 驱动一切”，
但 Higgs 有 $e^{-2\varphi}|DH|^2$ 和独立的涨落；L688 也承认
Higgs isocurvature 未算。且 L688 引用“for $\varphi\ge5$”的估计，
实际 CMB pivot 的 $x_*=\beta\chi_*/M_{\rm Pl}\simeq4.27$，
$\varphi_*=x_*/2\simeq2.13<5$。条件不覆盖自身参数。
应把 L302 改为“tree-level adiabatic 主导”并明确把 isocurvature 作为待算项；
不要把 $\varphi\ge5$ 的估计用于 $\varphi_*=2.13$。

### B2. $f_{\rm NL}^{\rm local}$ 的符号

L269 写
$f_{\rm NL}^{\rm local}=-\frac5{12}(1-n_s)\sim-0.02$。
单场慢滚的 Maldacena 一致性关系是
$f_{\rm NL}^{\rm local}=+\frac5{12}(1-n_s)\sim+0.02$。
符号写反（数值大小可忽略，但属于公式错误）。
且该句引用的 `Planck2018` 是 VI（宇宙学参数），
$f_{\rm NL}$ 的结果来自 Planck 2018 IX，引用不对。

### B3. 量子抖动比少写了 $2\pi$

L267：
$\Delta\chi_{\rm quant}/\Delta\chi_{\rm class}
=H_{\rm inf}/(2\pi M_{\rm Pl}\sqrt{2\epsilon})
\sim6\times10^{-6}/\sqrt{\epsilon}$。
用其 $H_{\rm inf}=1.64\times10^{13}$、$M_{\rm Pl}=2.435\times10^{18}$
得 $H/(2\pi M)=1.07\times10^{-6}$，
所以应为 $\sim1.1\times10^{-6}/\sqrt{2\epsilon}
\sim7.6\times10^{-7}/\sqrt{\epsilon}$，
比稿中的 $6\times10^{-6}$ 小约 8 倍。结论不变，数值要改。

### B4. 参考文献的确定错误

1. `KuzminRubakov1998`（L1208）：
   写成 Phys. Rev. D **58**, 064002 (1998)。
   正确为 Phys. Atom. Nucl. **61**, 1028–1030 (1998)，
   arXiv:astro-ph/9709187。PRD 58 064002 不是这篇。
2. `Planck2018`（L1180）只给 Planck 2018 VI（宇宙学参数），
   却在多处拿它当 $f_{\rm NL}$ 与 isocurvature 的出处。
   $f_{\rm NL}$ 应引 Planck 2018 IX（A&A 641, A9, arXiv:1807.06210）；
   inflation/isocurvature 应引 Planck 2018 X（A&A 641, A10, arXiv:1807.06211）。
   建议拆成 PlanckVI/IX/X 三个条目。
3. `Markkanen2018`（L1218）是 “The 1-loop effective potential for the
   Standard Model in curved spacetime”，内容是单圈有效势，
   并非 Higgs isocurvature 的估计。L688 用它支持
   “isocurvature 低于 Planck 灵敏度”是误引；需换文献或删去。
4. 其余抽查的条目（Starobinsky1980、Zee1979、Smolin1979、
   Bezrukov2008、PlanckVI、BICEP2021、LiteBIRD2023、DESI2025、
   Ford1982、Markkanen2018 的卷页等）元数据看起来正确。
   但“当前 Δα/α 灵敏度”从未给出具体文献；补上原子钟/OKLO 等来源。

### B5. §V 的迭代历史残留与 T_reh 双基准

§V 同时保留了“指数框架的 heavy branch”（L461–L466）、
“transition-only light branch $g\simeq1.0\times10^{-7}$”（L467）、
“exact homogeneous $g\simeq1.5\times10^{-7}$”三层结果，且 L466 末尾仍写
“the full mode-equation calculation is deferred (Discussion)”，
随后 L467 又说已完成。读者会分不清哪个是最终结果。

同类问题：正文反复以 $T_{\rm reh}=10^9$ GeV 为 “fiducial”、
$N\simeq50.7$ 为 primary，但模型自己的 running-$\alpha_s$ anomaly 值是
$2.1\times10^8$ GeV、$N\simeq50.2$；附录和表又说 exact 用后者。
两者差在宣称的 O(1) 误差内，但建议统一：**以物理的 $2.1\times10^8$ GeV /
$N\simeq50.2$ 为主**，$10^9$ GeV 只作为历史参考，或反过来。
这也涉及摘要/结论的 “primary point”。

### B6. Tadpole 的“hard”与五位数抵消

已在 A6 中一并说明。若“five significant digits”指别的量（如要求保持
$V_c$ 或 $\alpha$ 不变的相对精度），请明确；否则删除。
另 L612 的 “tadpole to roughly five significant digits” 与
“current bounds 六阶以下”并排出现会令审稿人困惑。

---

## C. 低优先级 / 文字与格式

1. **L15–L16 的 `\providecommand{\gtrsim}{\geq}` 实际不生效（核对后：不是问题）。**
   `amssymb` 已先定义 `\gtrsim`，`\providecommand` 遇到已定义命令不会覆盖；
   从 `main.pdf` 提取文本可见 14 个 `≳` 和 9 个 `≲`。PDF 字形正确，无需改；
   若想简化导言区，可直接删除这两行 `\providecommand`。
2. **L48** “without field condensation, there is no spacetime gravity”与
   §VIII 的 $F(0)=0\Rightarrow G_{\rm eff}\to\infty$（强耦合而非无引力）
   相矛盾。改为“有效 Einstein–Hilbert 系数消失，经典 EFT 失效”。
3. **L1042–L1043** 说 cubic 项在 $\chi_{\rm end}\simeq0.94M$ 是 O(1)；
   但真正的 $x_{\rm end}=0.7637$、$\chi_{\rm end}=0.94M$ 与
   $\chi\sim M$ 一致。这里没大问题，只是措辞“effectively harmonic only for χ<<1.2M”
   的阈值可移入脚注。
4. **“L719 protected by the shift symmetry of the potential's construction”**：
   该势没有 shift symmetry，只有 $\mathbb Z_2$ 与 $\Phi_V$ 为驻点。
   “shift symmetry”改为“stationarity $V'(\Phi_V)=0$”。
5. **L885 “Rigorous results (exact analytic derivations)”** 中包含
   单圈 $\beta$ 函数、运行数值估计、甚至“anomaly dominated”结论；
   这些不是 exact analytic。建议只把真正的恒等式放这里，其余放
   “leading-order results”。
6. **参考文献年份字符串** `CODATA2014` 实际是 2016；仅影响名字，无大碍。
7. **摘要/结论中“absolute normalization closed”** 宜与“homogeneous level”
   一直挂钩；现在有些句子省略了 homogeneous，容易被读成已完全解决。
   看到正文和摘要大多有加，但结论段/可检验性段有的“absolute normalization”
   没有加限定，建议统一。
8. **长度与重复**：57 页中有大量的“候选/旧版本/本段曾用...”叙述；
   尤其 §V 和附录 D0。压缩到单向主线和明确标注的 Appendix 会显著降低
   审稿人的敌意。建议删掉所有旧框架段（保留表或注脚）。

---

## D. 分项结论（便于逐条修改）

| 编号 | 位置（当前行号） | 性质 | 处理 |
|---|---|---|---|
| A1 | 356–358, 386, 681, 1008 | 可能的遗漏：χ→HH 导数通道 | 先算 Γ，再重写“anomaly only” |
| A2 | 537, 1085–1090, 1119 | 公式/量级错误：K/Vc 应为 (H/m)^4 | 重推或改称势能位移 |
| A3 | 302 vs 872 | 理论矛盾：c_T | 删 L872 的速度修正 |
| A4 | 390, 659, 836 | 新 tadpole 后漏改旧数 | 统一为 4.8e-23 / 9.6e-23 |
| A5 | 304–309 | NLO n_s 公式与数值不符 | 删或重推 |
| A6 | 558–560, 612–614, 864 | 未引 companion；five digits 无推导 | 补引用和判据 |
| B1 | 302, 688 | 单场 no-isocurvature 过强 | 收回并无条件；补 φ*<5 |
| B2 | 269 | fNL 符号+Planck 子文献错 | 改 + 和 Planck IX |
| B3 | 267 | 少 2π 的数值 | 改 1.07e-6/(2π 后...) |
| B4 | 1208, 1180, 1218 | 文献错误 | 按上改 |
| B5 | 461–467 | 旧结果故事线未清 | 重写 §V 主线 |
| C1–C8 | 见上；C1 已核实为无效批评 | 文字与可读性 | 其余按条处理 |

**优先级建议：** A1、A2、A3 是审稿人最可能抓的硬问题；
A4–A6 是当前工作树中可直接修的同步问题；B4 是文献检查中已确认的最确定错误。
