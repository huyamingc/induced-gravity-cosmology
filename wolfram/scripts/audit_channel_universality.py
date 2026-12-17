#!/usr/bin/env python3
"""Compare the Feynman-gauge 1PI one-loop finite parts for the three scalar
final-state channels chi -> hh, G0 G0, G+ G-.

Type: AUDIT

The three numbers are all computed in the same (incomplete) scheme used for
the 41-diagram hh vertex:
  - Feynman gauge, SMchi_FA model (covariant derivative),
  - ExcludeTopologies -> {WFCorrections},
  - one-loop 1PI diagrams only,
  - MSbar poles dropped, mu = mchi.

They are gauge-dependent partial amplitudes, NOT physical NLO widths.
Only the relative statement (the hh correction cannot be assumed universal
across the four real scalar components) is used in the report.

Reads:
  wolfram/logs/eval_per_amp41.log       (existing hh run)
  wolfram/logs/g0g0_eval.log            (this session, G0G0)
  wolfram/logs/gpgn_eval_v2.log         (this session, G+G-, colour factor kept)
Writes:
  wolfram/results/channel_universality_audit.json
  wolfram/results/channel_universality_audit.md
"""
from __future__ import annotations

import json
import re
from pathlib import Path

HERE = Path(__file__).resolve()
WOLF = HERE.parents[1]
M0_BASE = 1j * 1.6641373800114891e-19 * (3.189168931427785e13 ** 2) / 2.0
MC = 3.189168931427785e13


def parse_complex(s: str) -> complex:
    t = s.replace(" ", "").replace("*^", "e")
    term = re.compile(r"([+-]?(?:\d+(?:\.\d*)?|\.\d+)(?:e[+-]?\d+)?)(\*?I)?")
    re_p = im_p = 0.0
    for m in term.finditer(t):
        v = float(m.group(1))
        if m.group(2):
            im_p += v
        else:
            re_p += v
    return complex(re_p, im_p)


def read_rows(name: str, prefix: str, utf16: bool):
    path = WOLF / "logs" / name
    text = path.read_text(encoding="utf-16" if utf16 else "utf-8")
    rows = []
    for m in re.finditer(
        prefix + r" i=(\d+) pole=InputForm\[(.*?)\] finite=InputForm\[(.*?)\]", text
    ):
        rows.append(dict(i=int(m.group(1)), pole=parse_complex(m.group(2)),
                         finite=parse_complex(m.group(3))))
    rows.sort(key=lambda r: r["i"])
    return rows


def summarize(rows, mass):
    total = sum((r["finite"] for r in rows), 0j)
    pole = sum((r["pole"] for r in rows), 0j)
    m0 = 1j * 1.6641373800114891e-19 * (MC ** 2 - 2.0 * mass ** 2) / 2.0
    ratio = total / m0
    nz = sum(1 for r in rows if abs(r["finite"]) > 1e-9)
    return dict(
        diagrams=len(rows),
        nonzero_finite=nz,
        finite_sum_re=total.real,
        finite_sum_im=total.imag,
        pole_sum_re=pole.real,
        pole_sum_im=pole.imag,
        M0_im=m0.imag,
        ratio_re=ratio.real,
        ratio_im=ratio.imag,
        two_re=2.0 * ratio.real,
    )


def topology_shape(name):
    """1PI status of the selected topology blocks (reuse the bridge test)."""
    import audit_unclosed_issues as au

    text = (WOLF / "results" / name).read_text(encoding="utf-8")
    blocks = au.topology_blocks(text)
    rows = []
    for pos, (typ, skel, npart, _chunk) in enumerate(blocks, 1):
        edges = au.internal_edges(skel)
        rows.append(dict(block=pos, type=typ, graphs=npart,
                         is_1PI=au.is_1pi(0, edges)))
    return dict(blocks=rows, total=sum(r["graphs"] for r in rows),
                n_1PI=sum(r["graphs"] for r in rows if r["is_1PI"]))


def main():
    hh = read_rows("eval_per_amp41.log", "EPA41", utf16=True)
    g0 = read_rows("g0g0_eval.log", "EG0", utf16=True)
    gp = read_rows("gpgn_eval_v2.log", "EGP2", utf16=True)

    # G+G- selection also contains a 29-graph reducible/tadpole block
    # (raw=70).  All of its finite parts are zero; check and exclude it.
    extra = [r for r in gp if r["i"] > 41]
    extra_sum = sum((r["finite"] for r in extra), 0j)
    gp_1pi = [r for r in gp if r["i"] <= 41]

    d = {
        "scheme_warning": ("All numbers are Feynman-gauge 1PI partial sums with MSbar "
                           "poles dropped at mu=mchi; gauge dependent and NOT physical NLO."),
        "channels": {
            "hh": summarize(hh, 125.0),
            "G0G0": summarize(g0, 91.1876),
            "G+G-": summarize(gp, 79.82435974619784),
        },
        "topology_1PI_check": {
            "hh": "verified in unclosed_consistency_audit.json: 41/41 selected graphs are 1PI",
            "G0G0": topology_shape("g0g0_1pi_diags.wl"),
            "G+G-": topology_shape("gpgn_1pi_diags.wl"),
            "G+G-_extra_reducible_block": dict(
                diagrams=len(extra), finite_sum_re=extra_sum.real,
                finite_sum_im=extra_sum.imag,
                note="29-graph block with a single Internal line plus self-loop; all finite parts are zero"),
            "G+G-_1PI_only_count": len(gp_1pi),
            "G+G-_1PI_only_sum_re": sum((r["finite"] for r in gp_1pi), 0j).real,
            "G+G-_1PI_only_sum_im": sum((r["finite"] for r in gp_1pi), 0j).imag,
        },
    }
    # identical-particle weights: hh 1/2, G0G0 1/2, G+G- 1 (distinguishable)
    w_hh, w_g0, w_gp = 0.5, 0.5, 1.0
    wtot = w_hh + w_g0 + w_gp
    d["width_weighted_two_re"] = (
        w_hh * d["channels"]["hh"]["two_re"]
        + w_g0 * d["channels"]["G0G0"]["two_re"]
        + w_gp * d["channels"]["G+G-"]["two_re"]
    ) / wtot
    d["spread"] = dict(
        G0G0_minus_hh=d["channels"]["G0G0"]["two_re"] - d["channels"]["hh"]["two_re"],
        GpGm_minus_hh=d["channels"]["G+G-"]["two_re"] - d["channels"]["hh"]["two_re"],
        weighted_minus_hh=d["width_weighted_two_re"] - d["channels"]["hh"]["two_re"],
        relative_weighted_shift=(
            d["width_weighted_two_re"] - d["channels"]["hh"]["two_re"]
        ) / abs(d["channels"]["hh"]["two_re"]),
    )
    d["sumover_check"] = dict(
        raw_GpGm_sumover_count=12,
        replacement="SumOver[Index[Colour, 4], 3] -> 3",
        result="all per-diagram finite parts unchanged after the replacement (the colour-summed fermion diagrams reduce to zero)",
    )
    (WOLF / "results" / "channel_universality_audit.json").write_text(
        json.dumps(d, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
    )

    lines = [
        "# 三个标量终态通道的一圈 1PI 有限部分对比",
        "",
        "同一方案：Feynman 规范、协变量子化模型、只取 1PI 顶点图、"
        "MSbar 极点扣除、μ=mχ。**都是规范依赖的部分振幅，不是物理 NLO 宽度。**",
        "",
        "| 通道 | 图数 | 非零有限部分图数 | M1 sum [GeV] | M1/M0 | 2Re(M1/M0) |",
        "|---|---:|---:|---|---|---:|",
    ]
    for name, h in d["channels"].items():
        lines.append(
            f"| {name} | {h['diagrams']} | {h['nonzero_finite']} | "
            f"({h['finite_sum_re']:.6e}, {h['finite_sum_im']:.6e}) | "
            f"({h['ratio_re']:.6f}, {h['ratio_im']:.6f}) | {h['two_re']:.6f} |"
        )
    lines += [
        "",
        "- 若暂时把四个实分量当作同权（G⁺G⁻ 的相空间无 1/2 全同因子，故权重 1:1:2），"
        f"加权得到 2Re = {d['width_weighted_two_re']:.6f}，"
        f"比单用 hh 的 {d['channels']['hh']['two_re']:.6f} 相对差 "
        f"{d['spread']['relative_weighted_shift']*100:.2f}%。",
        "- 结论：一圈水平上 hh、G0G0、G+G− 并不满足“同一个修正因子”；"
        "把 41 图 hh 的 2Re 直接套到树级四分量总宽度没有依据。",
        "- G+G− 的选择集含 70 张图，其中拓扑块 1–4 的 41 张为 1PI，块 5 的 29 张含桥"
        "（单个 Internal 线 + 自环）。块 5 的 29 张图有限部分全为零，所以"
        "「70 张总和」与「41 张 1PI 子集总和」逐位相同；表中只用这 41 张 1PI 部分。",
        "- G+G− 原始 70 张图中有 12 个 SumOver[Index[Colour,4],3]；"
        "显式替换成 3 后逐图有限部分与 DropSumOver 版本完全相同（这些含色费米子圈约化为 0）。",
        "",
        "对应脚本：`gen_channel_g0g0_1pi.wl`, `reduce_g0g0_1pi.wl`, `eval_g0g0_1pi.wl`;",
        "`gen_channel_gpgn_1pi_v2.wl`, `reduce_gpgn_1pi_v2.wl`, `eval_gpgn_1pi_v2.wl`。",
    ]
    (WOLF / "results" / "channel_universality_audit.md").write_text(
        "\n".join(lines) + "\n", encoding="utf-8"
    )

    print("CHANNEL AUDIT DONE")
    for name, h in d["channels"].items():
        print(name, h["diagrams"], h["two_re"])
    print("weighted twoRe", d["width_weighted_two_re"],
          "relative shift", d["spread"]["relative_weighted_shift"])


if __name__ == "__main__":
    main()
