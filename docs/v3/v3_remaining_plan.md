# v3 剩余项目修改计划与回归验证（2026-12-16）

基线：自洽固定点 `N=51.27796`, `T_reh=5.01116e9 GeV`, `Gamma=35.285 GeV`,
`g=3.20447e-8`, `m_psi=2.34205e10 GeV`。旧一次通过值
(37.8 / 5.19e9 / 51.29 / 3.15e-8 / 2.30e10) 已在正文、脚本和 README
中全部标记为 superseded。

## 计划（按顺序执行；每步后跑回归）

### P0-1. 回归基线
- 记录 `main_v3.tex`、`main_v3.pdf`、`scripts/v3_benchmark.json` 的 SHA256；
- 记录 v3 关键输出与通过状态；
- 保存 `psi_mode_oscillating.json` 的哈希，作为全量模式方程回归对照。

### P0-2. 新增 `scripts/v3_regression.py`
一个轻量、非模拟的 AUDIT：
1. 读取 `chi_to_hh_check.json`，重算固定点残差
   `N_for_T(T(Γ(N))) - N`，要求 < 1e-8；
2. 读取 `rematch_after_higgs.json`，重算匹配残差 `F(m)=0`，要求 < 1e-10；
3. 读取 `v3_benchmark.json`，确认 Γ、T、N、ns、r、lambda0、Hinf、
   g、m_psi、m_psi/H 在约定容差；
4. 扫描 `main_v3.tex`，确认摘要/Table 1 新值存在、旧一次通过值不再出现；
5. 以非零退出码报告任一失败。
运行：`python scripts\v3_regression.py`。

### P0-3. 全量模式方程回归（不改变 T，因为该程序不读 T）
- 备份旧 `scripts/psi_mode_oscillating.json`；
- 运行 `python scripts\psi_mode_oscillating.py`（约 4 min）；
- 比较新旧的 `matching.exact`、主要扫描值，确认变化在浮点/数值噪声内；
- 因为 T_reh 只进入最终线性稀释，这一步只确认模式谱/背景数值未漂移。

### P0-4. 重新生成依赖的新输出并复验
- `python scripts\chi_to_hh_check.py`
- `python scripts\rematch_after_higgs.py`
- `python scripts\v3_verify.py`
- `python scripts\v3_regression.py`
- 原有未改的 `verify_numerics.py` / `consistency_checks.py` /
  `audit_tex_numbers.py` / `audit_provenance.py` / `audit_readme_numbers.py`。
- 两次 `pdflatex main_v3.tex`。

### P0-5. 文档同步
- 根 README 的 V3 section 增加 `v3_regression.py` 及其作用/命令；
- 本计划末尾记录每一步结果（通过/残差/哈希）。

## 不在本轮（必须新物理计算，不能靠改文件）

1. **完整 O(g²) 规范/热场宽度与 off-equilibrium 衰变**：需要
   2 点自能/热场有限温计算；当前 `Gamma=35.285` 只是四实分量的树级
   归一化。完成前不得把固定点数值叫“最终”。
2. **新 T_reh 下完整模式方程**：本轮只重跑保存谱；T 在程序中只进
   线性稀释，因而不改变谱。如果要做“自洽再加热历史重积分”，需要
   耦合辐射/再加热背景，现有脚本不含。
3. **含膨胀 Floquet 与 3D lattice/backreaction**：线性 Minkowski
   带已收回，真实背景首轮检查仅给 O(1) 比值，不是严格 Floquet。
4. **最小 U(1)_D 模型的完整宇宙学**：Z′ 质量/混合、σ 相变、
   弦/拓扑缺陷、BBN。
5. **V_c=10^-47 与 V0=10^63 的 10^110 层级、Jordan cutoff**：没有
   对称性或现有方程可解，只能作为限制/新理论。
6. **152 条旧 claims 的 v3 化**：需要把新数值逐条登记成新的
   `verify_numerics` 风格 claim；当前只有 `v3_regression`、
   `v3_verify` 与 README 来源表的 v3 子集。

## 结果记录

- [x] P0-1 baseline hashes — `review_workspace/v3_regression_baseline_hashes.json`
- [x] P0-2 `v3_regression.py` passes:
      fixed-point residual `1.42e-14`, rematch residual `0.0`,
      regression report `scripts/v3_regression_report.md`;
- [x] P0-3 full `psi_mode_oscillating.py` rerun completed (143.2 s);
      the JSON differs from the pre-regression snapshot only in
      `runtime_s` (153.49 -> 143.21): all spectra/matching values identical;
- [x] P0-4 all checks/compile pass:
      `v3_verify`, `v3_regression`, `audit_readme_numbers`, and unchanged
      main.tex gates (152/0, 93/0, 0 untraced) pass;
- [x] P0-5 README updated with `scripts/v3_regression.py` and the command.

## 后续（按 roadmap 的“先 F 后 A”顺序）

- [x] **F（active claims 部分）**：新增 `scripts/verify_v3_claims.py`，
      登记 14 条 v3 active headline/derived claims；rounding-level
      tolerances；0 failures。输出 `scripts/v3_claims_report.{json,md}`；
      根 README 的运行顺序与 role 表已加入。
- [ ] **A（完整 O(g²) 宽度）**：还没有数值结果；必须先做 SM 规范/Yukawa
      单圈 on-shell 自能计算（见 `remaining_physics_roadmap.md` §A）。
      在它完成前，`Gamma=35.285 GeV` 只是 tree-level benchmark，所有
      fixed-point 数字保持 provisional。当前环境检查（2026-12-16）：
      无 Mathematica/wolframscript、无 FeynCalc/FormCalc/Package-X、
      pip 中无可用一圈包；因此不能在此环境实际运行该计算。需要先在具备
      Mathematica/FeynCalc 或等价 PV 代码的环境中实现；另须先定义
      IR-safe inclusive（χ→HH + soft gauge）观测量。
- [x] **B-0（冻结/再加热时序的便宜检查）**：
      `review_workspace/freezeout_vs_reheat_check.py` 给出
      N_freeze≈11.44、N(H=Γ)≈17.54（相差 6.09 e-fold），
      Γ/H_freeze≈1.07e-4，H_freeze/Γ≈9304；因此衰变浴在谱冻结之后很久才
      出现，支持“T 只进入线性稀释”的当前做法（量级估计）。
      早期物质占优下还估计 ρ_rad/ρ_m≈2Γ/(3H_freeze)≈7.2e-5，
      因而 ΔH/H≈3.6e-5——对冻结前谱的几何影响预计小约 10^{-5}。
- [ ] **B（完整辐射背景重积分）**：尚未做；B-0 只是时序检查。
- [x] **C1 延长线性扫描（2026-12-16）**：`scripts/floquet_expanding_higgs.py`
      背景延长到 N=5.0、积分到 Nmax=4.5；逐窗信号/基线比 0.57–1.25，
      无单调增长；只更新 main_v3 的 Revision note 数字与 README，不改变
      物理结论。仍不是严格 Lyapunov 指数或 lattice。
- [ ] C2 (lattice)、D、E：同 roadmap；当前未开工。
