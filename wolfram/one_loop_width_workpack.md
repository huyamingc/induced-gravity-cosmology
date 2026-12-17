# O(g²) χ→HH 宽度工作包（2026-12-16 启动）

状态：**已开始，未完成**。2026-12-17 复核发现本文件最初使用的
`m_chi^3/[8π M_P^2(6+1/ξ)]` 漏掉全同粒子因子 1/2，正确树级结果是
`m_chi^3/[32π M_P^2(6+1/ξ)] = 8.935 GeV`（见
`wolfram_install_status.md` 2026-12-17 节）。下文出现的旧值 35.285、
37.8 及 8π 均属历史记录，不可再引用。2026-12-17 13:40 又发现中间
FeynRules 模型漏用了协变导数 `DC`；据此得到的所有一圈数值均已作废并
归档在 `invalid_partial_derivative_20261217/`。当前只有重新导出的
协变模型和中间图数，尚未完成 on-shell 反项/规范检验，故没有最终
O(g²) 宽度。

## 1. 需计算的对象

修正后的 EF 相互作用写法
\[
\mathcal L\supset -\frac{\chi}{\Lambda_\chi}
(\partial_\mu H)^\dagger(\partial^\mu H),\qquad
\Lambda_\chi=\MP\sqrt{6+1/\xi}.
\]
当前 tree-level 四实分量结果
\[
\Gamma_{\chi\to HH}^{\rm tree}
=\frac{m_\chi^3}{32\pi\M^2(6+1/\xi)}=8.935\ {\rm GeV}.
\]
独立的振幅归一化核对见 `wolfram/scripts/chi_to_hh_amplitude_check.py`：
每个实分量的 $\chi h_a h_a$ 振幅为 $g(m_\chi^2-2m_h^2)/2$，四个相同终态相加
给出上式的 $32\pi$ 因子（相对差 $2.2\times10^{-16}$）。这只是
树级归一化核对，不是 O(g²) 结果。
目标：零温 on-shell 的 \(hh,hG^0,G^0G^0,G^+G^-,...\) 全部终态，
加 SM gauge/Yukawa 单圈修正；有限温项单独估计（当前
\(T_{\rm reh}/m_\chi\simeq1.6\times10^{-4}\)）。

## 2. 必须覆盖的图与物理

1. 外腿 H 波函数重整化（2 条外腿；区分 $p^2=m_\chi^2/4$ 的动量相关
   自能）；
2. 单圈顶点修正：$W^\pm,G^\pm,Z,G^0$ 交换；Higgs 四分成分量；
3. 顶夸克/Yukawa 的贡献（含 $t\bar t$ 虚修正（若通道开放））；
4. Higgs 自耦合 $\lambda$ 的一圈修正；与树级 $\Gamma$ 的合成；
5. 可能的新两体通道：$\chi\to W_L W_L$（由等价定理已包含在
   $G^\pm$ 部分），$\chi\to hh$ 等；需避免和四分量计数重复；
6. 红外/共线：规范玻色子质量提供调节；与实发射的处理一致。
7. 方案/尺度：MSbar $\to$ on-shell 或 fixed-order physical；记录 $\mu$，
   做 $\mu\in[m_\chi/2,2m_\chi]$ 稳定性检查。

## 3. 软件路线

- **精确路线**：用 FeynCalc/FormCalc/Package-X（或自写
  Passarino–Veltman）生成振幅和一圈积分；在 $\xi=11.1$ 的模型
  参数下数值求值。
- **自写路线**：在 SymPy 中写顶点、做 PV 缩减；用已知的一圈积分
  函数做数值积分（避免直接数值 IR 发散）。
- **验证**：
  - 树级极限回到 35.285 GeV；
  - 与光学定理/ $\mathrm{Im}\Pi$ 比较；
  - 单独关闭 gauge 耦合、只留 Higgs 自耦合时的结果自查；
  - 尺度变化记录为方案误差而非“修正”。

## 4. 有限温/背景

当前 $T_{\rm reh}/m_\chi\sim1.6\times10^{-4}$，热质量相对修正
$m_{\rm th}^2/m_\chi^2$ 约 $(gT/m_\chi)^2\sim10^{-7}$–$10^{-8}$。
先算热质量、Bose 因子；如果确实 negligible，就把
“zero-temperature on-shell + thermal estimate” 作为结果，而不是
声称做了完整有限温 QFT。

## 5. 第一个数值量级估计（不是结果）

作为开工前 sanity check，我做了 SM Higgs 外腿波函数的一圈
leading-log running（仅 external-leg，不含顶点/算子混合/有限项）：
从 $M_Z$ 到 $m_\chi=3.176\times10^{13}$ GeV 积分得到
\[
\int \gamma_H\,d\ln\mu\simeq-8.3\times10^{-4},\qquad
2\int \gamma_H\,d\ln\mu\simeq-1.66\times10^{-3},
\]
即外腿因数约 $0.9983$（0.17% 量级）。脚本：
`wolfram/scripts/sm_higgs_anomalous_dim_estimate.py`；输出
`wolfram/results/sm_higgs_anomalous_dim_estimate.json` 中显式标注
`status`/`warning`，防止被当作完整宽度结果。
**这只说明可能的修正不是巨大；不是宽度结果，不能拿来改
Γ=35.285 或整条 fixed point。** 由于 top Yukawa 和 gauge
项的抵消，符号/大小对高尺度输入敏感。

作为稳健性检查，`wolfram/scripts/one_loop_sensitivity.py` 计算了未来
一圈宽度若相对移动 ±1%/±5% 时的固定点响应（仍用 $g\propto T^{-1/2}$）：
$\delta\Gamma/\Gamma=+1\%$ 时 $\delta N=+0.00165$,
$\delta g/g=-0.25\%$；$+5\%$ 时 $\delta N=+0.0081$,
$\delta g/g=-1.21\%$（负号反号）。所以即便一圈修正达到 5%，
$N\simeq51.28$ 和 $g\simeq3.20\times10^{-8}$ 的物理结论都不会被
定性改变；但论文数值需等真正的一圈结果后才能替换。

## 6. 完成时应更新的文件

- 新脚本 `scripts/chi_to_hh_one_loop.py`（或 FormCalc 输出）；
- 新 JSON `scripts/chi_to_hh_one_loop.json`：各通道、各修正、总 Γ、
  scheme、尺度误差；
- `scripts/chi_to_hh_check.py` 的 fixed point 迭代改用新 Γ；
- `rematch_after_higgs.py`、`v3_benchmark.json`、`v3_verify.py`、
  `v3_claims_report`、README claim source map 全部重跑；
- 摘要/§IV/Table 1/§V/Conclusions 的数值；若修正 <1%，明确写
  “tree-level fixed point + <1% one-loop estimate”而不夸大为精确。

## 7. 当前结论

**下一步不能跳过本工作包直接宣称 O(g²) 已完成。**
本轮已经把 route、验证和输出 schema 固定；尚未产生 on-shell
gauge/Yukawa 单圈数值结果。
