# Frozen v1 → current v3：差异与合理性审阅（2026-12-17）

> **后续状态（2026-12-17 19:10）。** 本审阅撰写于最终统一修改之前，以下“仍需
> 注意”的六项指当时版本。作者随后确认：全部数值统一到 derivative-Higgs
> benchmark；NLO/Sudakov/EFT scheme 细节移入附录；保留 U(1)_D 构造并补
> anomaly check/caveat；删除 HuCompanion 引用；对 hard-tadpole 数值做独立
> 算术复核并更新。当前状态请以根 `README.md`、`main.tex` 和
> `SUBMISSION_CHECKLIST.md` 为准；下文保留的是修改前的审计记录。

对比对象：

- 冻结 v1：`archive/original_v1/main.tex`（949 行；SHA-256
  `4e246f44231b23c924090fbc8acef8af73015ef896b6f2fd84e2a1ef895aec2b`）
- 当前 v3：`main.tex`（1109 行）
- 机械 diff：`git diff --no-index archive/original_v1/main.tex main.tex`
  （已存 `docs/v1_to_v3_unified.diff`）；文件级统计为 +237 / −68 行
  （`git diff --stat`：305 changed lines including context），45 个段落级变动块。

本文只是一个差异与合理性审阅，不是完整 referee report；未改正文。

## 1. 主要修改

### 1.1 摘要与 headline 基准整体切换到 derivative-Higgs 通道

| 量 | frozen v1（anomaly 基准） | current v3（derivative-Higgs 基准） |
|---|---:|---:|
| \(N\) | 50.7（N=50 row: λ₀=6.70e−8, n_s=0.962, r=0.00425） | 51.28（λ₀=6.38e−8, n_s=0.9625, r=0.00405） |
| \(\Gamma_{\chi\to HH}\) | anomaly ~O(10^{-1}) GeV | tree 35.3 GeV |
| \(T_{\rm reh}\) | ~10^9 GeV | 5.01×10^9 GeV |
| \(g\)（dark matter） | 1.5×10^-7 | 3.20×10^-8 |
| \(m_\psi\) | 1.1×10^11 GeV | 2.34×10^10 GeV |

新基准来自自洽固定点（N→λ₀(N)→mχ→Γ→T→N）和精确同质 mode 谱在
新的 T 的重匹配。摘要从“reheating proceeds via anomaly”改为
“tree-level derivative-Higgs channel leading, with provisional caveats”。

### 1.2 新写了一个约 100 行的“Tree-level Higgs channel and its normalisation”小节

- 从 \(\Omega^{-2}=e^{-2\chi/f}\) 直接得到
  \(\mathcal L\supset-2g_\chi\chi|DH|^2\)；
- 给出实分量因子、顶点 \(2ig_\chi p_1\cdot p_2\) 和
  \[
  \Gamma_{\chi\to HH}=\frac{g_\chi^2m_\chi^3}{8\pi}\simeq35.3\,{\rm GeV};
  \]
- 重述自洽 fixed point 和 relatching；
- 加上了最新 NLO 状态：41 图 Feynman-gauge 的部分结果不是物理 NLO；
  Sudakov 双对数在 inclusive 宽度中 leading-log 抵消；UV matching
  条件；pure-EFT hybrid scheme 与 RG 方程；
- 该节在文字上还保留了一句“An earlier draft used 32π…corrected”
  的更正说明。

### 1.3 基准混用问题被显式处理

新增了多处 “Benchmark conventions” 段落（开篇及 §V 附近），明确：
大量详细表格/段落仍用 original locked-N=50 anomaly 基准
（T≈2.1×10^8, g≈1.5e−7, mψ≈1.1e11），而当前 primary 是
derivative-Higgs 修正点；旧的数字只作 reference comparison。Table 1
增加了 N=51.28 行；§V Table 2 加了一行 revised re-match 点。

### 1.4 暗物质部分

- 光分支从 `g≈1.5e−7` 更新到 `3.20e−8`, `mψ≈2.34e10`，并说明
  rematch 用的 mode-equation 谱、transition 形状系统误差等；
- 加入一个 minimal anomaly-free U(1)_D→Z2 方案：ψ_L,ψ_R 都是
  charge 1，加 charge-2 complex singlet σ；声称 anomalies cancel，
  属“existence of a UV completion”，但无其完整宇宙学；
- 修改了 heavy/light branch 的讨论、adiabaticity 参数和
  ψ production 的定量表述。

### 1.5 其他物理内容

- §VI 加入 “One-loop vacuum energy: frame factor and hard tadpole”，
  对量子真空能/硬 tadpole 进行讨论；
- Ricci-driven Δw 由 \((H_0/m_\chi)^2\sim2e−111\) 更正为
  \(\sim2.3e−223\)；给出 δΦ/ΦV≈3.2e−111、δV/V≈7.2e−111；
- 引力波速度的叙述改为“conformal transform preserves null cones，
  c_T=c at all epochs”，删掉旧的 \(\dotΩ/(HΩ)\) 修正说法；
- 增加 Planck NG/inflation、Enqvist 等参考文献；修正 Kuzmin–Rubakov
  的期刊信息；新增 `HuCompanion` (in preparation)；
- 很多措辞/限定和一致性改动：用词从 anomaly-only 转为
  derivative-Higgs primary；补充 Floquet 初检—“no strong growth”的收敛；
  将若干旧 g/mψ/g_eff 数值改成新基准；修 reference/citation 细节。
- 本轮提交清理又做了：comment 的 32π→8π、Code availability 指向
  v3 gates、去掉正文里的 README/Revision note/v3 等内部措辞。

## 2. 合理性判断

### 合理、且已经复算/验证的部分

- **8π 的树级宽度**：从 \(\Omega^{-2}\) 的线性项得到 \(-2g_\chi\)，
  再算相同实分量和 1/2 相空间因子，和 FeynRules/FeynArts 的
  \(2ig_\chi p_i\cdot p_j\) 顶点一致；35.285 GeV 是正确结果。
  （中间版本曾错误地用 32π，已经被更正；旧 32π 点保存在 JSON 的
  `superseded_wrong_32pi_point`。）
- **新固定点内部自洽**：v3_verify / 14 claims / v3_regression 都通过；
  59 pages，无 undefined references。
- **摘要和 headline 的切换**：只要 receiver 接受“leading tree-level
  derivative-Higgs channel”的物理前提，新的 T,N,g,mψ 一整套是从同一个
  fixed point 推导出来，内部自洽；显著不同来自新通道和改 \(\Gamma\)，
  不是随意改数字。
- **把旧 anomaly 基准标成 reference** 是必要且诚实的，避免两套数值混用。
- **GW speed 的更正**：conformal transformation 保 null cone 的论述比
  old \(\dotΩ/HΩ\) 修正更正；属于合理修正。
- **加入 anomaly-free U(1)_D toy realization**：作为假设性 UV 存在性
  论证是合理的（向量类 Dirac fermion 的 U(1)³、mixed anomalies
  可消；σ 不带 anomaly；剩下离散 anomaly 还应单独核对）。它不是完整的
  宇宙学模型，文中也如此说，语气合理。
- **移除/替换内部“v3/README/Revision note”措辞**是提交前的必要编辑。

### 需要谨慎/建议审阅者重点看的地方

1. **两套基准仍共存**：虽然每处都有 convention 提醒、Table 1 标注了
   旧 reference，但 v3 正文大量详细数字仍用旧 anomaly 基准，而摘要/
   headline 用新基准。这是最明显的审阅风险；如果时间允许，最好把
   详细表格也更新或至少增加“旧基准”列而不是只靠文字说明。
2. **新基准依赖 derivative-Higgs 通道的 tree-level 估计**：NLO 未闭合、
   41 图只是 Feynman-gauge 部分、UV matching 未知、Sudakov 双对数只有
   leading-log 相消证据。当前摘要已标注 provisional；应确保导言/结论
   始终维持这个限定，避免被解读成已闭合的预测。特别是 §IV 的最新增补
   NLO/Sudakov/EFT scheme 段落技术性很强，建议移到 appendix/supplement
   或明确列为“consistency check, not result”。
3. **新 U(1)_D toy model**：异常消除的群论可验证，但“discrete anomaly”
   （Z2–gravitational/mixed）具体条件、高能 Z′/σ 宇宙学、是否与 inflation
   共存等未完整分析；文中说“existence not full cosmology”是恰当的，
   但审稿人可能追问。
4. **hard tadpole / one-loop vacuum energy 小节**是重要的新物理主张，
   其 frame factor、UV 正则化和 fine-tuning 解释应该单独复核；
   这篇差异审阅没有独立重算这一整节。
5. 新引 `HuCompanion` 是 in preparation；如果审稿需要，应准备好提供
    preprint 或改为不依赖该引文的表述。
6. 许多数值（如 td / 78 GeV等）在细微修改，应确保旧的 `v3` 文档和
   archive 中的旧版本不会被误解为 current。

## 3. 结论

总体而言，**从 v1 到当前 v3 的修改方向是合理的**：主要是一次由
“anomaly-channel-only” 到 “self-consistent derivative-Higgs benchmark +
explicit caveats” 的版本升级，并伴随若干正当的修正（GW speed、
Ricci Δw、暗物质匹配、报告清理）。最需要 reviewer 注意的不是某一个
公式，而是**两套基准仍在并存、NLO 未闭合以及新增 UV/tadpole 部分
尚未独立完整验证**。如果按当前保守口径（tree-level benchmark + NLO 未闭合）
提交，这是诚实的；如果声称完整的 NLO/UV 结论，则证据还不够。
