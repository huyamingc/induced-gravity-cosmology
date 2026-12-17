# EPJC submission preflight — 2026-12-17

目标期刊：Eur. Phys. J. C（Springer Nature `sn-jnl`，SCOAP3）。

## 当前状态

- Active manuscript: `main.tex`（58 页）；compiled `main.pdf`。
- 活跃门控全部通过：
  - `python scripts/v3_verify.py` → exit 0
  - `python scripts/verify_v3_claims.py` → 14 claims / 0 failures
  - `python scripts/v3_regression.py` → exit 0
  - `python scripts/audit_v3_prose.py` → 39 checks / 0 failures
  - `python scripts/audit_tex_numbers.py` → exit 0
  - `python scripts/audit_repository_layout.py` → 19 checks / 0 failures
  - `pdflatex` ×2 → exit 0，58 pages；无 undefined references / missing figures
  - final build 无 overfull box、无 undefined references
- 数值完整链：`chi_to_hh_check.py` → `rematch_after_higgs.py` →
  `v3_verify.py` / `verify_v3_claims.py` / `v3_regression.py`。

## 已在本轮完成的提交清理

- [x] 修正 `main.tex` 顶部注释里过时的 “corrected 32\*pi tree width” → `8*pi`。
- [x] 更新 Code availability：当前 gate 是
  `scripts/v3_verify.py`, `verify_v3_claims.py`, `v3_regression.py`,
  `audit_repository_layout.py`；`scripts/run_all.py` 只验证 archived v1 baseline。
- [x] 清除正文中的内部仓库措辞：
  `Revision note` → 正常的 `Tree-level Higgs channel...` 小节；
  `v3 draft` → `An earlier draft`；
  去掉 `README.md` 等仓库指针；
  `Benchmark conventions (v3)` → `Benchmark conventions`。
- [x] README 增加 “One-loop / NLO work-area reading guide”，把最新 Wolfram
  树级修正、Sudakov、RG、EFT scheme、trial χff 模型、Rξ 尝试和状态 JSON
  逐项指向；更新 `wolfram/README.md`。
- [x] 新 Source zip 已生成：`submission/EPJC_v3_source_2026-12-17.zip`
  （由 `scripts/make_submission_zip.py` 重建；见 `README.md` “Submission packaging”）。
- [x] 已删除过期 `Suppl_Source_Files.zip` 和临时 `scripts/_diff.txt`。
- [x] `review_workspace/` 已清理：8 个关键 v3 文档移到 `docs/v3/`
  （索引 `docs/README.md`），before-tree-factor4 源码快照移到
  `archive/v3_before_tree_factor4/main.tex`，其余旧过程脚本/日志/页面图删除；
  README、handoff 和报告中的引用已同步。

## 2026-12-17 晚：按作者确认的五项选择完成

- [x] **全部统一到新 benchmark**：正文、Table 1 的基准行、Table 2
  （`treh_error_band_v3.py`）、§IV/§V、结论及附录中的旧 anomaly-baseline
  数字已替换/改写；Table 2 以 \(T_{\rm reh}=5.011\times10^9\) GeV
  为锚点，旧的 transition-only ×1.48 表已退役。
- [x] 修正 `m_psi/H_inf`：用 \(N=51.28\) 的 \(H_{\rm inf}=1.60\times10^{13}\) GeV，
  得 **1.464×10^-3**（旧 1.43 使用的是旧谱背景的 H_inf）；`v3_verify`
  现在直接除以 benchmark H_inf。
- [x] **NLO/Sudakov/EFT 细节**移入新附录 “One-loop electroweak status:
  Sudakov check and EFT scheme”（`\label{app:nlo}`）；§IV 主文只剩短 caveat。
- [x] **U(1)_D** 段补上 `U(1)_D^3`、mixed-gravitational、SM mixed 与残余 Z2
  anomaly check，并明确其不是完整 UV 宇宙学。
- [x] **删除 HuCompanion 引用**（正文 5 处 + bibliography）；相关结论改为
  独立陈述。
- [x] **hard tadpole / Ricci 数字独立复核**：`scripts/audit_hard_tadpole_v3.py`
  → `scripts/hard_tadpole_v3.json`。更新 \(\varphi_{\min}\simeq1.05\times10^{-25}\)、
  \(c\simeq3.8\times10^{39}\) GeV⁴、\(|\Delta\alpha/\alpha|\simeq2.1\times10^{-25}\)、
  \(\Delta w_{\rm Ricci}\sim2.1\times10^{-223}\)、\(\delta\Phi/\PhiV\sim3.1\times10^{-111}\)；
  小节保留在正文。
- [x] 长公式改为 `aligned` 消除 overfull；一致性修复后当前为 58 页。

## 2026-12-17 夜间：派生数字与 README 一致性修复

- [x] 修正正文残留旧基准数：引言 \(m_\psi/H_{\rm inf}\)、稀释因子、
  残余凝聚体、\(H_{\rm reh}\)/GW、\(V_{\rm end}/K_{\rm end}\)、anomaly 的
  \(\Delta N\)、硬 tadpole 残余位移、Tremaine–Gunn \(Q\)。
- [x] 修正 \(n_s\) 窗口逻辑：\(n_s\) 单独允许 \(N\approx44\)–\(73\)；
  瞬时重加热上限把物理窗口限制到 \([44.0,55.6]\)（\(2\sigma\)）。
- [x] 修正 README 旧 dark-matter 整节、`run_all.py` 入口和文件清单；
  增加 `requirements.txt` 和 `scripts/audit_v3_prose.py`。
- [x] `wolfram/README.md` 和根 README 注明：主 41 图模型仍用旧
  \(-g_\chi\) 归一化，仅可用于比值；trial 模型才用 \(2g_\chi\)。

## 提交前仍需作者确认/执行

- [ ] **commit/push 仓库**：目前 `git status` 有大量未提交/未跟踪的 v3
  文件（包括新 NLO scripts、`wolfram/`、`SESSION_HANDOFF.md`）。
  Code availability 指向公开 GitHub URL；提交前必须把 `main.tex`、
  gate 脚本和所需数据 commit/push（不要提交 `wolfram/archive/debug_outputs/`
  470 MB 等本地过程文件）。`docs/v3/` 的文档可随仓库提交。
- [ ] 用新 zip 上传；已生成
  `submission/EPJC_v3_source_2026-12-17.zip`（旧 `Suppl_Source_Files.zip`
  已删除）。
- [ ] 准备 cover letter（写明 SCOAP3/APC=0 可选；不要声称已闭合 NLO）。
- [ ] 最后确认作者信息、ORCID、front matter 与编辑部要求；正文已有
  Declarations（Funding, Competing interests, Ethics, Consent, Data, Code,
  Author contributions）和 AI-assisted tools statement。
- [ ] 确认是否接受 current conservative claim：**树级 benchmark（corrected
  8π）+ NLO 未闭合**；文中已明确提到 UV matching 是开放条件，且没有把
  NLO 数值写进 abstract/headline。若审稿要求绝对 NLO，需要先指定具体
  UV 完成。
- [ ] 若继续做 NLO：需要指定 UV 完成/匹配尺度，或按已写好的 pure-EFT
  scheme（`wolfram/results/eft_scheme_rg_2026_12_17.md`）只报
  \(g_\chi(\mu_0)\) 参数化结果；完整一般 \(R_\xi\)/LSZ 检查仍未完成。

## 不要进入 journal source zip 的东西

- `README.md`, `SUBMISSION_CHECKLIST.md`, `SESSION_HANDOFF.md`
- `docs/`, `MAINTENANCE.md`, `archive/`
- `wolfram/`（包括 470 MB debug archive、vendor、旧无效模型）
- LaTeX intermediates: `main.aux`, `main.log`, `main.out`
- 其他项目目录 `HolographicPastBoundary/`、`InducedGravity_ZPenergy_SpacetimeBubbles/`

## 可选清理（本地仓库，不是提交阻塞）

- `wolfram/archive/debug_outputs/`：约 470 MB 的失败 debug stdout，已被
  `.gitignore` 忽略，可从本地磁盘删除；`wolfram/README.md` 有记录。
- `wolfram/vendor/installers/` 约 10.5 MB 历史安装包，非当前运行必需。
- 不相关的未跟踪目录 `InducedGravity_ZPenergy_SpacetimeBubbles/` 不应提交；
  是否删除/移走由作者决定。
- 保留 `archive/original_v1/`, `archive/v3_promotion/`,
  `archive/v3_before_tree_factor4/` 与 `docs/v3/` 供追溯，不放入 journal zip。
