# main_v2 闭包状态总表（2026-12-16）

> 后续修正：本文件中的 37.8 GeV / 5.19e9 / 51.29 / 3.15e-8 / 2.30e10
> 是一次通过值；现已由自洽固定点（35.285 GeV / 5.01116e9 / 51.27796 /
> 3.20447e-8 / 2.34205e10）取代。详见推导 §20 与当前 `main_v3.tex`。

本表只汇总，不替代 `revision_derivations_2026-12-16.md` 中的推导。

## 已经闭合／改正（可以写进新版本）

- $\Delta w_{\rm Ricci}$ 的量级：$K/V_c\sim2.3\times10^{-223}$；静态势能偏移
  $\delta V/V_c\sim7.2\times10^{-111}$ 不等同于 $w$ 偏差。
- 张量速度：$F(\phi)R$ 型 Einstein-frame 张量严格 $c_T=c$；原 Discussion 中
  $\dot\Omega/(H\Omega)$ 的修正句已删除。
- NLO $n_s$ 公式、tadpole 后漏改的旧数、$f_{\rm NL}$ 符号、量子抖动 $2\pi$、
  参考文献（Kuzmin–Rubakov、Planck IX/X、Markkanen）已改。
- Higgs 动能项的共形归一化：未重标度 $H$ 的正确动能为
  $\Omega^{-2}|D_\mu H|^2$；以 $\tilde H=\Omega H$ 写时必须包括
  $\Omega^{-4}|D\tilde H-\tilde H\partial\ln\Omega|^2$。
- $\chi\to HH$ 的领头宽度：$\Gamma\simeq m_\chi^3/[8\pi M_{\rm Pl}^2(6+1/\xi)]
  \simeq37.8$ GeV（四个实分量的树级导数耦合；领头的
  $h+G^0+G^\pm$ / longitudinal $W,Z$ 已计入；剩余 $\mathcal O(g^2)$ 及
  完整 thermal field theory 未做）。
- 有限温修正：$T_{\rm reh}/m_\chi\sim1.6\times10^{-4}$；末态 Bose 因子和
  热质量修正可忽略（$\mathcal O(10^{-8})$ 级）。
- 新温度下用保存的 exact-homogeneous 谱重匹配：
  $N\simeq51.29$，$n_s\simeq0.9625$，$r\simeq0.00405$，
  $g\simeq3.15\times10^{-8}$，$m_\psi\simeq2.30\times10^{10}$ GeV。
  在现有代码工作流中 $T_{\rm reh}$ 只进入稀释因子（线性），模式谱独立。
- 最小 anomaly-free $U(1)_D\to\Ztwo^\psi$ 存在性构造：
  vectorlike Dirac $\psi$（$q_L=q_R=1$）+ charge-2 scalar $\sigma$。
  这不是完整的 UV 宇宙学模型。
- Higgs isocurvature 的领头随机平衡估计：能量份额约
  $6\times10^{-14}$，远低于 Planck；不是严格多场计算。
- Minkowski 固定振幅 Floquet 扫描出现窄带（$\kappa\simeq0.4$–$0.7$,
  $\mu\simeq0.13$–$0.22m_\chi$），但**实际振荡背景**（非对称势、振幅衰减、
  膨胀）的首轮扫描未见增长：逐窗口信号/无耦合基线比在0.56–1.25间且不随时间
  单调增长。不是 Floquet 证明，但**不支持强非微扰 Higgs 产生**。

## 尚未闭合（不能再冒充“从现有方程推出”）

1. **完整 $\mathcal O(g^2)$ 规范/热场修正与完整 off-equilibrium 宽度**：
   量级计算已做，精算未做。
2. **3D lattice / 含膨胀的本征值 Floquet**：线性做了一部分；不能作最终
   “preheating 已闭合”的陈述。
3. **Jordan-frame cutoff**：$\Lambda_J\sim M_{\rm Pl}/\xi\sim2.2\times10^{17}$ GeV、
   $\Phi_{\rm CMB}/\Lambda_J\sim30$。两种 frame 的 EFT 解释争议未解；只能声明
   采用 Einstein-frame 视角，不能证明争议消失。
4. **$V_c$ 的 $10^{110}$ 层级**：现有常数 $V_c$ 是独立输入，重场辐射修正使
   微调更严重；没有对称性或动力学从当前作用量推出其数值（Weinberg no-go）。
5. **3D preheating 对暗物质丰度的完整 backreaction**：未做。
6. **最小 $U(1)_D$ 模型的全宇宙学约束**（$Z'$ 质量、$\sigma$ 相变、kinetic mixing）
   未检查。

## 论文中不能使用的说法（即使改过）

- “anomaly-only reheating is established”；
- “$N=50.2$ is the self-consistent point”；
- “absolute normalization is closed” without “homogeneous background”；
- “the model is free of fine-tuning”；
- “Higgs isocurvature is computed/proven negligible”；
- “the UV completion is constructed” (only anomaly-consistent existence-level).

## 最自然的停止点

现有工作区能够靠保存数据和解析推导完成的，已经做到边际收益很低。
下一项真正需要新的数值计算（含膨胀的 Floquet／lattice 或多场 thermal
QFT 精算）或新理论假设（UV completion、暗能量动力学）。在未做这些之前，
继续加文字只会制造新的不可验证断言。
