# 主稿问题复核与新版本修改依据

日期：2026-12-16  
输入：`main_manual_check_2026-12-16.md`、工作区 `main.tex`（1236 行）。  
输出：本推导文件；`main_v2.tex`（从 `main.tex` 复制的新版本副本）。  
原则：**只在能写出代数或数量级推导时改公式；不能推导的保留为
明确假设或开放问题，不用措辞把它藏掉。**

---

## 1. 复核结果一览

| 编号 | 复核结果 | 是否可推导/修正 | 进入 v2 |
|---|---|---|---|
| A1 $\chi\to HH$ 导数顶角 | 顶角存在；衰变率待精确算 | 可推导出顶角；完整宽度需专算 | 加入明示段落与待算说明，不再称 anomaly-only 为闭合结论 |
| A2 $\Delta w_{\rm Ricci}$ | 已确认：应为 $(H/m)^4$ 级 | 可推导 | 改公式与数字 |
| A3 $c_T$ | 已确认：$F(\phi)R$ 的 $c_T=c$ | 可推导 | 删除错误的速度修正句 |
| A4 tadpole 后旧值 | 已确认 3 处漏改 | 可推导 | 全部同步 |
| A5 NLO $n_s$ | 已确认数值不符 | 可算 | 删除该 NLO 式子/错误误差声明 |
| A6 companion 无引用 | 已确认 | 补引用（in preparation） | 加 bibitem 与 `\cite` |
| B1 isocurvature | “单场无 iso”过强；$\varphi_*\simeq2.13<5$ | 不能推出为零，只能待算 | 改口径，不再引用不适用的 $\varphi\ge5$ 估计 |
| B2 $f_{\rm NL}$ 符号 | 已确认应为 $+5/12(1-n_s)$ | 可推导 | 改符号并引 Planck IX |
| B3 量子抖动比 | 已确认少 $2\pi$ | 可算 | 改数值 |
| B4 文献 | Kuzmin-Rubakov 卷页错；Planck 子文献混用；Markkanen 误引 | 可核对 | 修正/拆分 bibitem |
| C1 `\gtrsim` | **复核后不是问题**：`amssymb` 先定义，`\providecommand` 不覆盖；PDF 中为 ≳ | — | 无需改 |
| C2 “no gravity” | 与 $G_{\rm eff}\to\infty$ 冲突 | 可改写 | 改成“有效 Einstein–Hilbert 项消失，EFT 失效” |
| C4 shift symmetry | 势只有 $\mathbb Z_2$ 与驻点，没有平移对称 | 可改写 | 改 “stationary point” |

---

## 2. A1 的推导：$\chi\to HH$ 的导数顶角

### 2.1 顶角确实是树级存在的

用正文 L681 自己的写法（符号以该式为准）
\[
\mathcal L_{\rm kin}=\frac12(\partial\chi)^2+
\frac12e^{-2\varphi}|D_\mu\tilde H|^2,
\qquad \varphi=\frac{\chi}{M_{\rm Pl}\sqrt{6+1/\xi}}.
\]
把 $e^{-2\varphi}=1-2\varphi+\cdots$ 展开，三次项为
\[
\mathcal L_{\rm kin}\supset
-\frac{\chi}{M_{\rm Pl}\sqrt{6+1/\xi}}|D_\mu\tilde H|^2.
\]
这是一个三次导数顶角：一个 $\chi$、两个 Higgs（或 Goldstone/纵向规范）
对。它不需要 Higgs VEV；高温度对称相也成立。因此任何“reheating is
driven solely by conformal anomaly”的断言都必须先证明该通道
被抵消或可忽略。

### 2.2 量级

先按第二轮（§12）确定的正确归一化：用未重标度的 Jordan-frame $H$，
Einstein-frame 动能是 $\Omega^{-2}|D_\mu H|^2=e^{-2\varphi}|DH|^2$。
展开 $e^{-2\varphi}=1-2\varphi+\cdots$ 后
$\mathcal L_{\rm int}=-(2\chi/(M_{\rm Pl}\sqrt{6+1/\xi}))|DH|^2$。
把 $H$ 写成四个实分量并求和，每个实分量的耦合
$g=1/(M_{\rm Pl}\sqrt{6+1/\xi})$，于是
\[
\Gamma_{\chi\to HH}=4\cdot\frac{g^2m_\chi^3}{32\pi}
=\frac{m_\chi^3}{8\pi M_{\rm Pl}^2(6+1/\xi)}
\simeq37.8\,{\rm GeV}.
\]
这里用了正文 $m_\chi=3.25\times10^{13}$ GeV、$\xi=11.1$。
与正文的 $\Gamma_{\rm anom}\sim0.1$ GeV 相比，大两个多量级。
对 $g_*=106.75$ 的瞬时再加热公式
\[
T_{\rm reh}\simeq \left(\frac{90}{\pi^2g_*}\right)^{1/4}
(\Gamma M_{\rm Pl})^{1/2}
\]
代入 $\Gamma\simeq38$ GeV 得
$T_{\rm reh}\simeq5.2\times10^9$ GeV；
用现有 $N(T_{\rm reh})$ 表插值得 $N\simeq51.3$。
它比异常通道的 $2.1\times10^8$ GeV 高得多，也高于正文用的
$10^9$ GeV fiducial。

**复核结论**：顶角存在是严格的；完整宽度要包括 Higgs doublet 的四个实分量、
Goldstone 模和规范玻色子；上面的 $37.8$ GeV 是树级、忽略
多重态/规范相互作用的导数耦合估计，量级可信，但完整计数仍未做。
它不可能被当成“无此通道”。在 v2 中写明该通道与量级，并把
“anomaly-only”及据此的 $N\simeq50.2$ 叙述降级。

---

## 3. A2 的推导：$\Delta w_{\rm Ricci}$ 的正确量级

正文 L1085–L1090 的线性响应是（第一步没有问题）
\[
\delta\varphi\equiv\frac{\delta\Phi}{\Phi_V}
\sim\frac{\xi R}{2\lambda_0\Phi_V^2}
=\frac{R}{m_\chi^2(6+1/\xi)},
\qquad m_\chi^2=\frac{2\lambda_0M_{\rm Pl}^2}{\xi^2(6+1/\xi)} .
\]
在 $z=0$，取 $R_0\simeq9.2H_0^2$、
$\Phi_V=M_{\rm Pl}/\sqrt{\xi}$：
\[
\delta\varphi\simeq3.23\times10^{-111}.
\]
时间变化给动能
\[
K\simeq\frac12\dot{\delta\Phi}^{\,2}
\simeq\frac12\Phi_V^2H_0^2\delta\varphi^2,
\qquad
V_c=3\Omega_\Lambda H_0^2M_{\rm Pl}^2.
\]
故
\[
\frac{K}{V_c}
=\frac{\delta\varphi^2}{6\Omega_\Lambda\xi}
=\frac{1}{6\Omega_\Lambda\xi}
\left(\frac{H_0}{m_\chi}\right)^4
\times\left(\frac{R_0}{H_0^2}\right)^2\frac1{(6+1/\xi)^2}
\simeq2.29\times10^{-223}.
\]
没有 $R_0$ 的更简单阶估即
\(\Delta w_{\rm Ricci}\sim (6\Omega_\Lambda\xi)^{-1}(H_0/m_\chi)^4
\sim10^{-223}\)。
而位移造成的**势能偏移**是
\[
\frac{\delta V}{V_c}
=\frac{\frac12m_\chi^2M_{\rm Pl}^2(6+1/\xi)\delta\varphi^2}{V_c}
\simeq7.2\times10^{-111}.
\]
所以 L537/L1087/L1119 写的 $2\times10^{-111}$ 是
势能偏移的相对值，不是 $K/V_c$，也不是 $w$ 的偏差。
**修正结论：$\Delta w_{\rm Ricci}\sim10^{-223}$；势能偏移
$\sim7\times10^{-111}$，两者都要远低于任何灵敏度。**

---

## 4. A3：$c_T$ 的正确陈述

对 $F(\phi)R$ 型理论，
Einstein-frame 张量二次作用量只含
\(\frac{M_{\rm Pl}^2}{8}(\partial h_{ij})^2\)；标量场 $\chi$ 只通过势能
进入背景。张量满足 $c_T=1$ 精确成立，且共形变换保持零锥，
Jordan-frame 的物理速度亦为 $c$。因此：

- L302 的 $c_T=1$ 正确；
- L872 的“暴胀期间 $\partial_t\Omega$ 可修改 $c_T$、$\delta c_T/c\sim
  \dot\Omega/(H\Omega)\sim\epsilon$”是错误；删除该段。
- 这不意味着高阶曲率项（如 $R^2$、$R_{\mu\nu\rho\sigma}^2$）不能修改
  $c_T$；但本作用量没有那些项，不能把它们偷偷当成本模型的效果。

---

## 5. A4：tadpole 后的数必须统一

新 §VI 给出：
\[
\varphi_{\min}=4.8\times10^{-23},\qquad
\Delta\mathcal A/\mathcal A\simeq2\varphi_{\min}=9.6\times10^{-23},\qquad
|\Delta\alpha/\alpha|\simeq9.6\times10^{-23}.
\]
因此：

- **L836** 的 $\Delta\alpha/\alpha\le10^{-110}$ 必须换为
  $|\Delta\alpha/\alpha|\simeq9.6\times10^{-23}$，是
  “约五至六阶低于当前灵敏度”，不是低 90 阶。
- **L390** 的“after reheating δΦ/Φ_V∼10^{-111}”中的总残余
  位移要改成 $4.8\times10^{-23}$；对其 q 参数按
  $(\delta\Phi/\Phi_V)^2(m_f/m_\chi)^2$ 重算仍远小于 1。
  （同一段用大振幅 O(1) 得到的 $q\sim(m_f/m_\chi)^2$ 是另一个极限，
  两者不要混写。）
- **L659** 的残余位移 $\sim10^{-111}$ 改成 $4.8\times10^{-23}$。
- L630 的 $6.3\times10^{-111}$ 是 Ricci 分量，可保留；
  L866 已写 tadpole 是主导，正确。

---

## 6. A5：$n_s$ NLO 式

正文 (L304–L309)
\[
n_s\simeq1-\frac2N-\frac3{2N^2}+\mathcal O(N^{-3}),
\]
用其定义 $N=\ln(a_{\rm end}/a_*)$：
$N=50$ 得 0.9594，正文表格 exact PS 是 0.9616，差 $2.18\times10^{-3}$。
在 $\beta=\sqrt{2/3}$ 的 Starobinsky 极限同样差 $2.2\times10^{-3}$。
因此不能声称 NLO 式与 exact PS 之差 $\le3\times10^{-4}$。
**处理：** v2 删除这个 $N^{-2}$ 式与相应误差主张，只用
exact PS (eq. obsPS) 与表格；若一定要给大-$N$ 展开，必须用
代码中真正验证过的 general-$\beta$ 式并在正文写出。

---

## 7. A6 / B：其余可核对项

1. **companion**：没有 bib 条目。v2 加
   `\bibitem{HuCompanion} Y. Hu, \emph{Conformal weighting of the quantum
   vacuum energy in induced gravity: ...} (in preparation, 2026).`
   并把 L559、L864 的 “companion publication” 改成 `\cite{HuCompanion}`。
   这不是用引用替代推导：v2 只把已经在主稿中的汇总结果标明来源，
   同时表示 it is not yet peer reviewed。
2. **“cancellation ... five significant digits”**：没有判据。
   按 $\Delta\alpha$ 已低于当前限；按 $V_c$ 需要约 $10^{67}$ 的抵消。
   v2 删除“five significant digits”这一句，换成
   “硬 tadpole 加重了 UV 抵消要求”，避免自相矛盾。
3. **$f_{\rm NL}^{\rm local}$ 符号**：单场慢滚一致关系为
   \(+\frac5{12}(1-n_s)\sim+0.02\)，不是负号。v2 改正。
4. **量子抖动**：
   \(H/(2\pi M_{\rm Pl})=1.07\times10^{-6}\)，
   所以 \(H/(2\pi M\sqrt{2\epsilon})=7.6\times10^{-7}/\sqrt\epsilon\)。
   原文 $6\times10^{-6}/\sqrt\epsilon$ 大 8 倍。v2 改。
5. **文献**：
   - Kuzmin & Rubakov 正确出处 Phys. Atom. Nucl. **61**, 1028 (1998),
     arXiv:astro-ph/9709187；不是 PRD 58, 064002。
   - 拆分 `Planck2018`：VI (A&A 641 A6, arXiv:1807.06209)；
     IX (A&A 641 A9, arXiv:1807.06210) 用于 $f_{\rm NL}$；
     X (A&A 641 A10, arXiv:1807.06211) 用于 isocurvature/暴胀。
   - `Markkanen2018` 是单圈有效势，不含 Higgs isocurvature 估计；
     改引 Planck X 作为实验限，去掉不实归因。
6. **$\varphi_*=2.13<5$**：把 L688 依赖 $\varphi\ge5$ 的估计
   改成“isocurvature 贡献未计算；不能声称已由 Planck 允许”，并把
   L302 的“single field → no isocurvature”改成条件语句。
7. **$\Phi=0$ “no spacetime gravity”**：改为“有效 Einstein–Hilbert
   系数为零；$G_{\rm eff}\to\infty$，经典 EFT 失效；不是无引力”。
8. **“shift symmetry”**：改为“stationary point $V'(\Phi_V)=0$”。

---

## 8. 过度防御 / 回避项：逐条“能否推导”

这里把“保守”分成两类：**必要边界**与**过度 hedging**。前者不能删，
但应只说一次；后者在改稿时删重复，或者把不能推导的变成清楚假设。

| 现有说法（位置） | 能否推导？ | 处理 |
|---|---|---|
| “$V_c$ calibrated, not predicted / $10^{110}$ 未解释”（摘要、§I、§VI、§IX、§X、§XI 多次） | **不能**从现有作用量推出 $V_c$；它是经验输入 | 在摘要与 §VI 各保留一次；删其余重复，不要用“模型统一”掩盖 |
| “dark matter is a candidate; stability relies on assumed anomaly-free $Z_2^\psi$” | **不能**从现有 EFT 推出异常抵消 UV | 保留 conditional，但只放摘要 + §V 的 UV 段；正文报出已算的 $g$ 与 $\Omega$ |
| “inflationary initial condition $\chi\gg M$ assumed” | **不能**由作用量推出 | 保留一处（§III开头的 conditional statement），不要在每次结果前重复 |
| “absolute normalization closed at homogeneous level; lattice remains” | **不能**据此称完全闭合；3D 未算 | 一处主述 + §XI放开放问题；去掉每个结论后的重复长括号 |
| “Higgs isocurvature deferred; EFT cutoff contested; swampland” | 这些是未解的物理问题，不是修辞可解决的 | 保留但压缩到各自一个自然段，不放摘要堆叠 |
| “all entries except dark matter are established at the level of rigorous field theory” | **不能**这么说；有 order estimates、单圈、假设 | 改为“the leading-order framework is analytic; remaining order estimates are flagged” |
| “the only substantive open issue is the Higgs field-space metric” | **不对**：还有 CC、UV、lattice、cutoff、DM stability | 改成“among the SM-embedding issues ...”；同时把 §XI 列表当指标 |
| “No fine-tuning is introduced” | 与 $10^{110}$、tadpole 矛盾 | 限定为“no new RG fine-tuning beyond the already-declared CC tuning” |
| “this is not a prediction / observational inert”等重复 | 多为必要限定，但重复会像自我否定 | 把 status 做成统一标签（rigorous / matched / assumed / open），正文不再反复道歉 |
| “falsifiable prediction $r>0.01$ excludes model” | 有条件：在 $\xi$ 窗口与该 $N$ 定义下成立 | 保留但写条件；不要用绝对“proves” |

**总结：** 过度防御不等于要删掉真限制；**不能推导的诚实说明要保留，
但集中到一个 Scope/limitations 段；能推的（tadpole、cT、Δw、n_s 等）
则用公式更新，而不是再加免责声明。**

---

## 9. v2 的具体编辑清单

已在这个副本上做（不覆盖原 `main.tex`）：

1. 更正 $\Delta w_{\rm Ricci}$：主文 537、附录 D5 的公式与
   数值；单列势能偏移与 $K/V_c$ 的区别。
2. 删除 Discussion #16 的 $c_T$ 速度修正句，并保留
   Einstein-frame $c_T=1$ 的正确陈述。
3. 同步 tadpole 后的 3 处旧值（390、659、836）。
4. 删除错误的 $n_s$ NLO 式与“差 $3\times10^{-4}$”的说明。
5. 加 companion bibitem 并改两处引用；删“five significant digits”。
6. 改 $f_{\rm NL}$ 符号；改量子抖动 $2\pi$ 数值。
7. 修 Kuzmin–Rubakov；拆分 Planck VI/IX/X；去掉 Markkanen 误引；
   收回单场“无 isocurvature”的绝对断言并写明 $\varphi_*\simeq2.13$。
8. 修“无引力”“shift symmetry”等措辞；压缩几句防御性重复。
9. **未在 v2 里擅自完成**：$\chi\to HH$ 的完整宽度和
   由它重算 $T_{\rm reh}/N$ 的整条定量链；正文以明示的
   “channel exists, calculation needed” 插入，并把
   anomaly-only 的结论降级。否则将是把未证明的假设写成结果。

**编译验证：** 用 `pdflatex` 从项目根目录编译
`review_workspace/main_v2.tex` 两次，输出 `main_v2.pdf`（修订开始 57 页，后续加入修订说明后 58 页），
`main_v2.log` 中无 undefined reference、multiply-defined label、
LaTeX error 或 undefined control sequence。修改没有覆盖 `main.tex`。

---

## 10. 尚需作者/合作者决定

1. 若要把 $\chi\to HH$ 正式纳入，请给出完整 Feynman 规则与
   doublet/规范/Goldstone 计数，重算 $T_{\rm reh}$ 和 $N$；
   在此之前只可把 $10^9$ GeV 当 fiducial，不可当计算结果。
2. 是否把 companion 的 one-loop 推导放到公开 arXiv；若没有，
   主稿新的 $10^{102}$、$\varphi_{\min}$ 仍不可被审稿人复核。
3. 是否以 $T_{\rm reh}=2.1\times10^8$ GeV（异常通道）还是
   $10^9$ GeV（fiducial）作为摘要主数值；目前正文两套并存。

---

## 11. 复核审稿人清单后的追加修订（2026-12-16）

审稿人列出的“畴壁 bias 未解决”在正文形成了两套互相冲突的文字：
旧段落仍说“bias-potential elimination open”“bubble nucleation 未计算”，
而 §XI 的更新段说 exact $\Ztwo$ 使 bias 恒零、无 finite-action bounce。
从模型本身可推出：exact $\Ztwo$ 禁止显式 bias；零 bias 的 vacua 严格简并；
$\varepsilon=V_0$ 的薄壁作用量约 $10^{11}$，从而成核可忽略。
**v2 追加修改**：删除 line 111 的 “bias-potential elimination open”，
并把三处 “nucleation-rate pending / not performed” 改成同一结论
（引 `HuCompanion`）。这样审稿人不能再以旧的“bias 未解决”句抓矛盾。

另外：所谓 “文末 RG 部分截断”在 `main.tex` 和 `main_v2.tex`/PDF 中
均未发生：Chapter VII RG 小节、Summary of embedding consistency、
thebibliography 和 `\end{document}` 完整，PDF 中也能检到
“RG stability” 段。若这是 PDF 阅读器/长行提取造成的错觉，可忽略；
若来自另一个版本，请发该版本再查。

---

## 12. 第二轮继续推导：$\chi\to HH$ 的数量级与 $T_{\rm reh}$ / $N$

### 12.1 场归一化已在第二轮确定

正文的 Jordan-frame Higgs 动能是 $|D_\mu H|^2$（原稿 L643 没有 $1/2$）。
由 $\tilde g_{\mu\nu}=\Omega^2g_{\mu\nu}$ 得
$\sqrt{-g}g^{\mu\nu}=\Omega^{-2}\sqrt{-\tilde g}\tilde g^{\mu\nu}$，
因此若保留未重标度的 Jordan-frame $H$，Einstein-frame 动能是
\[
\Omega^{-2}|D_\mu H|^2=e^{-2\varphi}|D_\mu H|^2.
\]
若改用正文定义的 $\tilde H=\Omega H$，则必须写成
\[
\Omega^{-4}\left|D_\mu\tilde H-\tilde H\,\partial_\mu\ln\Omega\right|^2,
\qquad \Omega=e^\varphi ,
\]
**不能**只写 $\frac12e^{-2\varphi}|D\tilde H|^2$（原先的 v2 方程）。
原式是漏了一个 $\Omega^{-2}$ 并漏掉场重定义的导数混合项；
v2 的 Eq.~\eqref{eq:LkinH} 已按上式改正。

### 12.2 宽度

将未重标度的 $H$ 分成四个实分量：
$|D_\mu H|^2=\frac12\sum_{a=1}^4(\partial_\mu h_a)^2+\cdots$，
并展开 $e^{-2\varphi}=1-2\varphi+\cdots$，得
\[
\mathcal L_{\rm int}\supset-\frac{2\chi}{M_{\rm Pl}\sqrt{6+1/\xi}}
\cdot\frac12\sum_a(\partial h_a)^2
=-\sum_a\frac{\chi}{M_{\rm Pl}\sqrt{6+1/\xi}}(\partial h_a)^2 .
\]

对 $L=-g\,\chi(\partial h)^2$（$h$ 实标量），两体衰变的振幅为
$\mathcal M=2g(k_1\cdot k_2)=g m_\chi^2$；对两个相同的末态粒子，
相空间对称因子 $1/2$ 给出
\[
\Gamma_a=\frac{|\mathcal M|^2}{32\pi m_\chi}
=\frac{g^2m_\chi^3}{32\pi}.
\]
四个实分量求和后为 $\Gamma_{\rm tot}=4\Gamma_a
=g^2m_\chi^3/(8\pi)$。

代入 $g=1/(M_{\rm Pl}\sqrt{6+1/\xi})$ 得
\[
\Gamma_{\chi\to HH}\simeq
\frac{m_\chi^3}{8\pi M_{\rm Pl}^2(6+1/\xi)}
\simeq37.8\,{\rm GeV}.
\]
这里的四个实分量树级计数只是量级；Goldstone/纵向规范玻色子的
高能等价定理和规范多重态会修改系数，但不改变 $\mathcal O(10\text{–}40)$ GeV。
原先按错误动能公式得到的 9.46 GeV 不再作为正式范围。

### 12.3 对再加热温度的映射

用正文的标准瞬时再加热公式和 $g_*=106.75$：
\[
T_{\rm reh}(\Gamma)
=\left(\frac{90}{\pi^2g_*}\right)^{1/4}(\Gamma M_{\rm Pl})^{1/2}.
\]
对 $\Gamma\simeq37.8$ GeV：
\[
T_{\rm reh}\simeq5.2\times10^9\,{\rm GeV}.
\]
用 `scripts/treh_error_band.json` 里现有的 $N(T_{\rm reh})$ 表在
$\ln T$ 上插值（`review_workspace/chi_to_hh_check.py`）：
\[
N\simeq51.29.
\]
比原稿的 $N\simeq50.2$（异常通道的 $2.1\times10^8$ GeV）高约
$1.1$ 个 e-fold，也高于 fiducial 的 $50.7$。
对应的 $n_s$ 与 $r$ 变化很小（仍落在 Planck 允许窗口内）；
但暗物质匹配 $g\propto T_{\rm reh}^{-1/2}$ 会随之改变。
按 `treh_error_band.json` 在 $\ln T$ 上插值到 $T_{\rm reh}=5.19\times10^9$
GeV：$N\simeq51.29$、$n_s\simeq0.9625$、$r\simeq0.00405$。
表中 $g$、$m_\psi$ 是 transition-only 基准；在对数 $T$ 上插值到
$5.19\times10^9$ GeV 得 transition-only $g\simeq2.1\times10^{-8}$，
乘 exact-homogeneous 因子 1.48 后 $g\simeq3.1\times10^{-8}$、
$m_\psi\simeq2.2\times10^{10}$ GeV。
这与从 exact anchor 做 $g\propto T^{-1/2}$ 缩放的
$3.0\times10^{-8}$ 一致（约 5%）。仍必须重新跑 mode equation 才能定。

**结论：** 这个通道的初算不是“毁掉模型”，反而会把它拉回到
$T_{\rm reh}\sim5\times10^9$ GeV；
但它把“异常通道是唯一且 self-consistent 的 $N\simeq50.2$”替换成
“需重算的 $N\simeq51.3$”。在完成 doublet/Goldstone/规范计数前，
v2 只能把它标成 provisional（v2 Revision note 已这样处理）。

---

## 13. 第三轮继续推导：Higgs 等曲率的领头估计

### 13.1 作为旁观场的 Higgs

用正确的 Einstein-frame 动能 $\Omega^{-2}|D_\mu H|^2$，定义
\[
\hat H\equiv H/\Omega=H e^{-\varphi}.
\]
则 Higgs 动能（忽略导数混合的一阶项）为
$|D_\mu\hat H|^2$，而势能成为
\[
\Omega^{-4}V(H)
=\lambda_H\left(|\hat H|^2-\frac{v^2}{2\Omega^2}\right)^2
\cdots .
\]
在暴胀期间 $\Omega\gg1$：与 $\hat H$ 有关的是质量项被
$1/\Omega^2$ 压低，四次项系数仍是原来 $\lambda_H$。
所以 $\hat H$ 是一个**轻的、带四次自耦合的旁观场**。

### 13.2 随机平衡与能量份额

采用单场四次势的 de Sitter 随机平衡结果（Enqvist–Meriniemi–Nurmi,
JCAP 10 (2013) 057）：
\[
\langle|\hat H|^2\rangle^{1/2}\simeq
0.36\,\lambda_H^{-1/4}H_{\rm inf}.
\]
取 $\lambda_H=0.01$–$0.1$、$H_{\rm inf}=1.64\times10^{13}$ GeV，
则
\[
\rho_H\sim\frac{\lambda_H}{4}\langle|\hat H|^4\rangle
\simeq 0.0042\,H_{\rm inf}^4
\]
（这个 leading estimate 基本与 $\lambda_H$ 无关），因而
\[
\frac{\rho_H}{3M_{\rm Pl}^2H_{\rm inf}^2}
\simeq 2\times10^{-3}\left(\frac{H_{\rm inf}}{M_{\rm Pl}}\right)^2
\simeq6\times10^{-14}.
\]
若 Higgs 在暴胀后通过其 SM 规范耦合/四次耦合把能量交给辐射，
它留下的“量子涨落型”等曲率不可能大于这个正在被稀释的
能量份额（局域 Higgs 密度相对起伏为 $\mathcal O(1)$ 时也只是这个量级）。
Planck 2018 X 对等曲率的约束在百分数标高，因此
这个领头估计比约束小约 11 个数量级。

### 13.3 什么还没有证明

- 此估计用了四次势随机平衡的标准结果，没有解本模型的
  $\hat H$--$\chi$ 导数混合多场方程。导数混合在 $\varphi\simeq2$ 时
  不是零，可能改变 equilibrium 的 $\mathcal O(1)$ 系数。
- 它把“Higgs 涨落成为辐射等曲率”简单等同于能量份额；
  如果 Higgs 在主导能量衰减前成为 curvaton 式的曲率源，
  转换函数会复杂。按本稿的 anomaly 再加热估计，
  inflaton 衰变远晚于 Higgs 的规范/四次相互作用振荡，
  所以没有明显的 curvaton 增强通道，但这需要显式演化。
- 因此 v2 将“未计算”改为**领头估计（~10^-13，远低于 Planck）**并保留
  “dedicated multifield computation deferred”，不是把它写成严格结果。

**评审判定：** Higgs isocurvature 这一条很可能不是新的致命问题；
它最多需要补一个多场确认。剩余真正未闭合的仍是
$\mathbb Z_2^\psi$ 的 UV completion、$V_c$ 的宇宙学常数层级、
Jordan-frame cutoff，以及 3D 非微扰再加热。

---

## 14. 第四轮继续推导：一个最小的 anomaly-free $U(1)_D\to\mathbb Z_2^\psi$ UV 完成

原稿在 §V 假定 $\Ztwopsi$ 来自某个 anomaly-free 的
$U(1)_D$，并说通常需要加重费米子。实际上一个非常小的
vectorlike 实现即可（至少满足 anomaly 条件）：

- $\psi_L,\psi_R$ 都带 $U(1)_D$ 电荷 $1$；它们组成一个 Dirac 费米子。
- 加一个 SM 单态复标量 $\sigma$，带 $U(1)_D$ 电荷 $2$；
  $\langle\sigma\rangle$ 把 $U(1)_D\to\Ztwo^\psi$ 破缺。
  （$\sigma$ 的相位：$\psi\to e^{i\alpha}\psi$，$\alpha=\pi$ 即
  $\psi\to-\psi$；$\sigma\to e^{2i\alpha}\sigma=\sigma$ 保持偶。）
- 规范反常：对 Dirac 费米子，左手 Weyl 电荷 $q=1$，右手共轭的
  Weyl 电荷 $-1$；因此 $U(1)_D^3$: $1^3+(-1)^3=0$，
  mixed $U(1)_D$–gravitational: $1+(-1)=0$；
  $\psi$ 是 SM 单态，SM 混合反常全为零；标量无规范反常。
- Majorana 项 $\psi_L^T C\psi_L$ 带 $U(1)_D$ 电荷 $2$，
  **被禁止**；Dirac 项 $\bar\psi_L\psi_R$（等价于 $\bar\psi\psi$）
  电荷 $-1+1=0$，允许。
- 新粒子是一个高标高 $Z'$ 和 $\sigma$ 的径向模；假定它们高于
  暴胀/再加热能标，对低能 EFT 无影响。

**结论：** “需要额外 anomaly-canceling heavy fermions”不是必要前提；
一个 vectorlike Dirac $\psi$ + 带电荷 2 的标量 $\sigma$ 已足以给出
anomaly-free 的离散规范对称性。这个构造是 existence-level；
还没有检查 $U(1)_D$ 规范耦合、$Z'$、$\sigma$ 的宇宙学/热质量/相变，
也没有处理 kinetic mixing，因此不能写成已完成 UV 模型。
但它把“$\Ztwopsi$ 只是未经证实的假设”降为
“有一个具体的 anomaly-consistent UV 机制可以产生它”。

---

## 15. 第五轮：$\chi\to HH$ 的 Goldstone/规范计数（领头阶闭合）

暴胀后在 $T_{\rm reh}\gtrsim10^9$ GeV，电弱对称性已恢复；
Higgs doublet 有四个实分量。导数耦合
\[
\mathcal L_{\rm int}\supset
-\frac{\chi}{\MP\sqrt{6+1/\xi}}
\sum_{a=1}^4(\partial h_a)^2
\]
中的四个实分量不是四个独立 Higgs 粒子：在高能（$m_\chi\gg m_W,m_Z$）下，
等价定理把纵向 $W,Z$ 的振幅等同于被吃掉的三个 Goldstone 模的振幅；
未破缺相中它们就是 doublet 的三个 Goldstone/纵向分量。
因此“四个实分量”已包含 $h$、$G^0$、$G^\pm$（或 $h+W_L+Z_L$）的
领头阶总和，没有漏掉一个额外的树级 longitudinal 通道。

横极化 $W_T,Z_T$ 的振幅需要额外的规范因子（leading 为
$\mathcal O(g^2)$），有限温度质量也给出 $\mathcal O(gT/m_\chi)^2$
的修正；在 $T\sim5\times10^9$ GeV 时
$gT/m_\chi\sim10^{-4}$，确实是小修正。

**结论：** 领头的 $37.8$ GeV 已经包含 Higgs、Goldstone 和 longitudinal
gauge；还需的只是 $\mathcal O(g^2)$ 的规范/热修正以及完整
mode-equation 重匹配，而不是漏了一个数量级的通道。
这在 v2 的 Revision note 中已把“counting not completed”
改为“leading four-real count + O(g²) corrections remain”。

---

## 16. 第六轮：热场修正是否还需要“完整热场衰变率”

在 $T_{\rm reh}\simeq5.2\times10^9$ GeV：
\[
\frac{T_{\rm reh}}{m_\chi}\simeq1.6\times10^{-4},
\qquad
\frac{m_\chi/2}{T_{\rm reh}}\simeq3.1\times10^3 .
\]
末态玻色子的 Bose 增强因子
$1+2n_B(m_\chi/2)\sim1+2e^{-3.1\times10^3}$，
完全可忽略；有限温 Higgs 热质量估计为
$m_T\sim\mathcal O(0.5\,T_{\rm reh})\sim2.5\times10^9$ GeV，
相对 $m_\chi$ 约 $10^{-4}$，相空间修正为 $\mathcal O(10^{-8})$。
在 $T_{\rm reh}$ 至多比其高一个量级的范围内仍小。

因此**不必先做一整套有限温 QFT**：零温树级宽度加
$\mathcal O(g^2)$ 规范修正已经足够估计。真正剩下的是：

- 规范耦合的 $\mathcal O(g^2)$ 修正（预期几个至几十 %）；
- 用新的 $T_{\rm reh}\simeq5.2\times10^9$ GeV 完整重跑
  暗物质 mode-equation 匹配，得到新的 $g,m_\psi$，而不是仅由
  $g\propto T^{-1/2}$ 缩放。

这两项都是“计算工作”，不是新的理论假设；可以在现有 v2 上继续。

---

## 17. 第七轮：用保存的 exact-homogeneous 谱在新 $T_{\rm reh}$ 下重匹配

`scripts/psi_mode_oscillating.json` 已保存了 exact-homogeneous 背景的
$n_\psi(m)/H_{\rm inf}^3$ 谱（11 个质量点）。在固定 $g_*$ 下
\texttt{cosmo\_model.dilution} 与 $T_{\rm reh}$ 成正比（它含
$T^4/T^3=T$），因此丰度
$\Omega_\psi\propto m\,n_\psi(m)\,T_{\rm reh}$。
不必重新积分模式方程，只需解
\[
m\,n_{\rm exact}(m)\,[T_{\rm reh}/T_0]
=m_0n_{\rm exact}(m_0)
\]
（$T_0=2.1\times10^8$ GeV）。对保存的 11 点谱做 $\ln m$--$\ln n$
插值、二分求解（`review_workspace/rematch_after_higgs.py`）得到

\[
\frac{m_\psi}{H_{\rm inf}}\simeq1.405\times10^{-3},\quad
\frac{n_\psi}{H_{\rm inf}^3}\simeq1.82\times10^{-6},
\]
\[
g\simeq3.15\times10^{-8},\qquad
m_\psi\simeq2.30\times10^{10}\ {\rm GeV}.
\]
这与此前只用标度 $g\propto T^{-1/2}$ 的估计
$g\simeq3.0\times10^{-8}$ 只差约 5%，说明新的匹配在轻分支上
自洽。自由流长度按 $m_\psi^{-1/2}$ 粗估会比旧点多约 2 倍，
但仍约 $10^{-19}$ Mpc，仍是冷暗物质。

**注意：** 这是对已保存 exact-homogeneous 谱在新温度下的
重匹配，不是把 Higgs 通道加入后的完整重新积分；后者仍需做。
但至少 $T_{\rm reh},N,g,m_\psi$ 的数值方向已经确定：
$N\sim51.3$，$g\sim3.2\times10^{-8}$，$m_\psi\sim2.3\times10^{10}$ GeV。

**进一步核对：** 在 `psi_mode_oscillating.py` 中，
`T_REH_MODEL` 只出现在 `omega_of` 的稀释因子（以及打印/常数）
中；`build_backgrounds()` 和模式方程计算不使用 $T_{\rm reh}$。
因此在这个数值工作流内，$T_{\rm reh}$ 的作用就是线性的稀释因子，
重匹配已经等价于在固定均一背景下的完整重新匹配；只有当 Higgs
通道在 freeze-out 前改变了背景时，才需要重新积分。当前
$\Gamma_{\rm HH}\sim38$ GeV 对应远晚于 $H_{\rm inf}=1.64\times10^{13}$ GeV
的衰变，且模式生成在端初，故不应期待这一修正改变 $n_\psi(m)$。
若要用新通道完全替换异常通道，仍需把膨胀历史/再加热时间的
自洽解完整重跑；但 $T_{\rm reh}$ 对暗物质谱的显式依赖只有稀释。

---

## 18. 第八轮：Higgs 导数耦合的线性 Floquet 预估（3D 工作的第一步）

对未重标度的 Higgs 分量，时间依赖的 $\Omega^{-2}=e^{-2\varphi}$
给出模式方程（FRW，$k$ 共动，Minkowski 局部近似）
\[
\ddot h+(3H-2\dot\varphi)\dot h+\frac{k^2}{a^2}h=0.
\]
令 $h=e^{\varphi}u$，忽略膨胀时
\[
\ddot u+\left[\frac{k^2}{a^2}
 \ddot\varphi-\dot\varphi^{\,2}\right]u=0.
\]
取端初的谐振近似 $\varphi(t)=A\cos(m_\chi t)$、
$A\simeq0.4395$，令 $\tau=m_\chi t$、$\kappa=k/(am_\chi)$：
\[
u''+\left[\kappa^2-A\cos\tau
-\frac{A^2}{2}(1-\cos 2\tau)\right]u=0.
\]

用 DOP853 积分一个周期并求 monodromy 矩阵本征值
（`review_workspace/floquet_higgs_check.py`）：

| $\kappa$ | $|\lambda|_{\max}$ | $\mu/m_\chi$ |
|---:|---:|---:|
| 0.30 | 1 | 0 |
| 0.40 | 3.16 | 0.183 |
| 0.50 | 4.01 | 0.221 |
| 0.70 | 2.26 | 0.130 |
| 1.00 | 1 | 0 |

**发现：** 出现 $\kappa\simeq0.4$--$0.7$ 的宽带，
$\mu\simeq(0.13$--$0.22)m_\chi$。取 $m_\chi=3.25\times10^{13}$ GeV，
$\mu\simeq(4$--$7)\times10^{12}$ GeV，与端初 Hubble
$H_{\rm end}\simeq9.6\times10^{12}$ GeV 同量级（$\mu/H_{\rm end}\sim0.4$--$0.7$）。
这不是效应极小的微扰衰变，而是可能显著的非微扰 Higgs 产生。

**限制：** 本扫描用了固定振幅、忽略膨胀、忽略 Higgs 自耦合和后反作用；
没有求带膨胀的 Floquet 谱，也没有 lattice。所以这只是一个警示：
原稿只检查了费米子/规范玻色子参数共振，未包括 Higgs 导数耦合；
在给出最终再加热结论前必须做含膨胀的 Floquet/格点算。
该预警已写入 v2 的 Revision note；它不属于已闭合结果。

---

## 19. 第九轮：把 Higgs 模式方程放到真实振荡背景上

上一节的 Minkowski 谐振扫描用了 $A=0.44$ 的对称余弦近似。
但实际背景有两个缺失：$\varphi$ 的振荡围绕 0 **并不对称**（势
$V_0(1-e^{-2\varphi})^2$ 在两边不对称），振幅也随膨胀下降。

这一轮用 `scripts/psi_mode_oscillating.py` 的同一套慢滚 + 振荡背景
算法再生了 $\chi(N)$、$H(N)$、$\varphi(N)=\beta\chi/(2M_{\rm Pl})$：
在 $N=0$–$4$ 中 $\varphi\in[-0.0945,0.3818]$，$H_{\rm end}
=3.94\times10^{-6}M_{\rm Pl}\simeq9.6\times10^{12}$ GeV。
对实标量 $h$（未重标度 Higgs 分量）解
\[
h_{NN}+\left(\frac{H_N}{H}+3-2\varphi_N\right)h_N
+\frac{k^2}{a^2H^2}h=0 .
\]
用同一 $H(N)$、同一 $k$、同一初值，比较了有 Higgs 导数耦合和
关闭 $\varphi_N$ 的 **无耦合基线**；扫描
$\alpha\equiv k/H_{\rm end}=0.2$--$3.0$（对应 Minkowski 带附近
$\alpha\simeq1.4$--$2.4$）。结果：

- 有耦合/无耦合的 $u=a^{3/2}e^{-\varphi}h$ 最大振幅比只约
  $1.00$--$1.10$（最大在 $\alpha\simeq1.4$--$1.8$）；
  $\alpha=0.2$ 的比值约 1.00，$\alpha=3$ 约 0.86；
- 逐窗口（0–0.5、0.5–1、1–2、2–3、3–3.5 e-fold）的比值在
  $0.56$--$1.25$ 之间波动，**没有随时间单调放大的趋势**；
- 没有看到 Minkowski 估计里那种 $|\lambda|\sim3$--$4$ 的明显增长；
- 说明**固定振幅、对称谐振的 Minkowski 带是过度简化**，真实背景
  （不对称势 + 振幅衰减）至少把线性增长压到 $O(1)$。

**限制：** 这是把两初值解的振幅与无耦合基线比较的初步扫描，
不是严格 Floquet 指数（初态任意、有 $H$ 振荡、无 backreaction，
没有做 $\alpha$ 的细网格和收敛检验）。不能据此说共振已排除。
但 v2 中已把上一轮的“可能显著非微扰 Higgs 产生”更新为
“Minkowski 带未被实际膨胀背景的首轮检查支持”，避免让一个
过度简化的预警留在正文中。

---

## 20. 自洽固定点：Higgs 通道不能用一次通过值

发现前面 §17 的 $37.8$ GeV / $5.19\times10^9$ GeV / $N=51.29$ 是
**一次通过**值：它用了 $N=50$ 的 $m_\chi=3.25\times10^{13}$ GeV 算
$\Gamma_{\chi\to HH}$。但 $m_\chi$ 本身随 $\lambda_0(N)$ 变；必须解
\[
N\;\to\;\lambda_0(N)\;\to\;m_\chi(N)\;\to\;
\Gamma_{\chi\to HH}(m_\chi)\;\to\;T_{\rm reh}\;\to\;N(T_{\rm reh}).
\]
用 `scripts/chi_to_hh_check.py` 作固定点迭代（5 次收敛）得：
\[
N\simeq51.277960,\qquad
\lambda_0\simeq6.380820\times10^{-8},\qquad
m_\chi\simeq3.175538\times10^{13}\ {\rm GeV},
\]
\[
\Gamma_{\chi\to HH}\simeq35.2850\ {\rm GeV},\qquad
T_{\rm reh}\simeq5.011163\times10^9\ {\rm GeV}.
\]
把新 $T_{\rm reh}$ 代回 `scripts/rematch_after_higgs.py`：
\[
\frac{m_\psi}{H_{\rm inf}}\simeq1.429124\times10^{-3},\quad
g\simeq3.204465\times10^{-8},\quad
m_\psi\simeq2.342048\times10^{10}\ {\rm GeV}.
\]
其他插值/导出量：$H_{\rm inf}\simeq1.59961\times10^{13}$ GeV，
$n_s\simeq0.962513$，$r\simeq0.004051$，
$V_0\simeq4.552\times10^{63}$ GeV$^4$，$U^{1/4}\simeq8.214\times10^{15}$ GeV。

**教训：** 这是上一轮的一次通过近似误差（$\Gamma$ 低约 6.7%、
$T_{\rm reh}$ 低约 3.4%），不是新的物理效应。已把
`scripts/chi_to_hh_check.py` 改成固定点迭代，`rematch_after_higgs.py`
从 `chi_to_hh_check.json` 读取自洽温度；`main_v3.tex` 中旧的一次通过
值（37.8、5.19、51.29、3.15e−8、2.30e10、1.44e−3 等）已全部更新。
