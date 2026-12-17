# 剩余科学项目的执行路线图（2026-12-16）

原则：这些不是改文字或补 README 能完成的。每一项都需要一个**新计算**、
**新数据产物**，再经过 `v3_verify`/新的 claim 注册表和回归门。下面给出可
真正开始的步骤、验证条件和应该得到的文件。

## 0. 优先级排序

1. **A. 完整 O(g²) 宽度**：它直接改变我们现在的 Γ=35.285 → T_reh →
   N、g、mψ 整条固定点，是所有数值结论的上游。
2. **B. 耦合辐射背景的再加热重积分**：确认 mode 生成期间 Γ 是否完全
   可以忽略；当前只是用静态背景重匹配。
3. **C. 严格 Floquet / 3D lattice**：当前第一轮线性检查只说明“没有
   立即危险”，不是严格排除。
4. **D. UV U(1)_D 模型的宇宙学**：有 anomaly-free 构造不等于有 viable
   UV model。
5. **E. V_c 层级与 Jordan cutoff**：不是计算问题，是新 UV/动力学假设，
   单独作为未来工作；没有新输入时不应继续加承诺。
6. **F. 全量 v3 claims 注册表**：工程性很强但可做，可在 A–D 前先做，
   让以后每次数值改动自动把关。

---

## A. 完整 O(g²) 宽度

当前只算了 derivative coupling 的树级、四个实分量
`ΓχHH=35.285 GeV`。

### 具体做什么
1. 固定 EF 的相互作用写法
   \[
   {\cal L}\supset \frac{\chi}{\Lambda_\chi}
   (\partial_\mu H)^\dagger(\partial^\mu H),
   \qquad
   \Lambda_\chi=\MP\sqrt{6+1/\xi}.
   \]
   核对符号和 1/2 对称因子；用光前公式或标准矩阵元
   $\mathcal M(\chi\to h^a h^b)$ 验证树级宽度。
2. 计算 SM 规范/Yukawa 单圈修正的 **on-shell** 宽度：
   - $Z,W$ 交换的顶点/波函数/质量修正；Higgs 自作用；
   - 顶夸克（若运动学允许；$m_t\ll m_\chi$）作为 Yukawa 修正；
   - 必须包括 $H$ 四分量（$h,G^0,G^\pm$）的等价定理对应通道；
   - 红外发散须与实发射/入射热浴处理一致；在零温 on-shell 宽度中
     用适当自能虚部。
3. 至少给出一个可复核的计算平台：FeynCalc/FormCalc 或自写
   Passarino–Veltman；输出每个图、总修正、renormalization scheme
   和 scale 依赖。
4. 有限温：当前 $T_{\rm reh}/m_\chi=1.6\times10^{-4}$。先计算热质量
   和 Bose/Einstein 因子（已估计 $10^{-8}$ 以下）；如果确实 negligible，
   不要求完整 finite-T QFT；但要在 result 中明确写“零温 on-shell +
   有限温估计”。
5. 把新宽度做成 `Gamma_HH_one_loop` 字段更新
   `chi_to_hh_check.py`，重新在 N→λ0→mχ→Γ→T→N 固定点上迭代到收敛。

### 验收
- 树级极限回到现有 35.285 GeV；
- 与光学定理/幺正性 $\mathrm{Im}\,\Pi$ 一致性；
- 通过 $m_\chi\to0$ 与 $\xi\to\infty$ 的极限检查；
- 给出总宽度、方案、误差，然后整条数值链重算；
- 结果写入新 JSON + README 的 claim map；旧的 35.285 保留为 tree reference。

## B. 耦合辐射背景的完整再加热

### 具体做什么
1. 先读取 `psi_mode_oscillating.py` 的 freeze-out 时间，比较
   $t_{\rm freeze}$ 与 $t_{\rm reh}\sim H^{-1}|_{H=\Gamma}$；若
   $t_{\rm freeze}\ll t_{\rm reh}$，理论上背景在 freeze-out 前不受 Γ
   影响（现在看到的是这一情形），但要用数字证明。
2. 写一个 `background_reheating.py`（新 COMPUTE）：联立
   \[
   \ddot\chi+3H\dot\chi+\partial_\chi V_E=-\Gamma_\chi\dot\chi,\qquad
   \dot\rho_r+4H\rho_r=\Gamma_\chi\dot\chi^2,
   \]
   \[
   3\MP^2H^2=\tfrac12\dot\chi^2+V_E+\rho_r
   \]
   （具体能量转移形式须保证总 ρ 守恒；用 $\Gamma\rho_\chi$ 还是
   $\Gamma\dot\chi^2$ 要按宽度定义选定并验证）。
3. 用该背景重做 psi 模式方程积分（含 $\omega_k(t)$ 全历史），
   而不是只把 T 乘进稀释；至少检查 $n_\psi(m)/H^3$ 与旧谱之差。
4. 解固定点：$N$ 影响 $\lambda_0,m_\chi,\Gamma$，而 $\Gamma$ 又影响
   $T_{\rm reh}$/背景；在收敛后给出新的 Γ–T–N–g–mψ 表。
5. 验证：
   - 关闭 Γ 的极限回到当前谱；
   - 总能量守恒 $\rho_{\rm tot}a^3$ 在辐射+压力less 项的误差 < $10^{-6}$；
   - 网格/步长收敛；
   - 与玻尔兹曼近似 $T_{\rm reh}=(90/\pi^2g_*)^{1/4}\sqrt{\Gamma M}$ 比较。

### 验收
若 $n_\psi$ 在 freeze-out 前对 Γ 只有 <1% 影响，可以正式写“T 只进入
稀释”；若 >1%，必须用新背景更新 g/mψ 及摘要。

## C. 严格 Floquet 与 3D lattice

### 先做 C1：含膨胀的线性 Floquet（低成本）
- 用实际非对称背景 φ(N)、H(N)（已有 `floquet_expanding_higgs.py`）；
- 用 $u=a^{3/2}e^{-\varphi}h$ 消去一阶导数，定义转移矩阵/最大 Lyapunov
  指数而不是简单振幅比；
- 对 κ=k/(a_end mχ) 做细网格（约 0.01 间距）、不同初态/起点收敛；
- 计算每个 band 的 $\mu/H$ 与积分增长 $g_{\rm eff}=\int \mu H^{-1}dN$；
- 含 H 振荡、非对称性和 `H(N)` 的数值导数，检查误差。

### 再做 C2：3D lattice（只有 C1 发现增长或需最终 cross-check）
- 用两/四实分量 Higgs doublet + χ 的经典场方程；
- 初始条件来自 C1 的量子涨落谱；网格至少 64³/128³ 收敛；
- 包括 Friedmann 方程、宇宙膨胀、Higgs 自/规范耦合（可先只做 Higgs）；
- 测：能量密度分数、χ 凝聚体寿命、谱指数、backreaction；
- 与 C1 的线性增长率比较；再做 64³/128³ 收敛。
- 若 C1 确认无增长，正式把 3D lattice 降级为“验证性 future work”，
  不要声称已做过。

## D. 最小 U(1)_D 模型完整宇宙学

当前只有 anomaly-free 构造：ψ 电荷 1、σ 电荷 2。要做：
1. 写全标量势 $V(\sigma,\Phi)$ 与 U(1)_D 规范耦合，包括允许的
   $\epsilon F^{\mu\nu}_D F_{\mu\nu}$ kinetic mixing；给出耦合常数/VEV
   的约束；
2. 检查 U(1)_D→Z2ψ 的 breaking scale $v_\sigma$：若 $\sigma$ 在 ≥T_reh
   就转成 VEV，热历史和 $m_{Z'}\sim g_Dv_\sigma$；若更低，相变/弦；
3. 宇宙学约束：$Z'$ 质量(LEP/LHC)、kinetic mixing 的 BBN/氘核、
   $\Delta N_{\rm eff}$、宇宙弦（Abelian Higgs 的 $G\mu$）、
   σ 与重场的相互作用/衰变；
4. 对允许参数做至少一维扫描，给出 $g_D,v_\sigma$ 的可行区间；
5. 若没有可行区间，就诚实改成“minimal anomaly-consistent extension 不
   viable，需要 additional fields”。

## E. V_c 的 10^110 层级与 Jordan cutoff

这两项**无法由当前单一作用量推出**。若继续：
- **V_c**：必须引入新机制（unimodular gravity、sequestering、额外对称性/
  动力学、或软破缺的 shift symmetry）。任何方案都需证明不引入新的微调，
  并与通胀/暗物质兼容。没有这些输入时只能保留为 calibrated parameter。
- **Jordan cutoff**：需要显式 UV completion（额外标量/规范自由度、强
  耦合/部分幺正化或 emergently induced gravity），然后计算从 Λ_J 到 MPl
  的 matching；只把 Λ_J 换写法不算解决。当前只能保留 EF 视角与
  conceptual limitation。

## F. 全量 v3 claims/回归注册表

（可在 A-D 之前先做，纯工程）
1. 将 `scripts/verify_numerics.py` 的 claim API 参数化出 manuscript
   path/version，或新建 `scripts/verify_v3_claims.py`；
2. 把 v3 所有仍被正文使用的数值（新 + 旧 reference）登记；旧基准标
   `legacy=True`，用 context 限定避免被误当新主值；
3. 将 `audit_tex_numbers.py`/`provenance_map.py` 参数化或加 `--tex
   main_v3.tex`，让反向 audit 也覆盖 v3；
4. 生成 updated `v3_provenance.json/md`；保留 main.tex 的 152 claims
   不动；
5. 以后每改动一个数值必须经过：
   `compute -> v3_verify -> v3_regression -> claim/audit -> README map`。

## 建议的实际开工顺序

先做 **F（半天，纯工程）** 以锁定 baseline；然后 **A（1–2 周）** 和
**B（数天）**；之后 **C1**（数天）决定是否需要 3D；**D** 是另一篇
工作体量；**E** 是长期新理论项目。

如果暂不做新计算，v3 应停止在“自洽固定点 + 所有旧值明确标注 reference”
的工作版状态；不要把 10^110、cutoff 或 lattice 当作已经解决的结论。
