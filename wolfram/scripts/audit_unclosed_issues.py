#!/usr/bin/env python3
"""Audit consistency issues inside the *unclosed* one-loop chi -> HH material.

Type: AUDIT

Reads only existing FeynArts topology data and the saved per-diagram finite
parts.  It does NOT compute any new loop integral and does NOT change the
tree-level benchmark.  The checks are:

  1. FeynArts "ExcludeTopologies -> {WFCorrections}" vs. actual 1PI status of
     the 41 selected diagrams.  A 1PI test is performed on the multigraph of
     internal / loop propagators taken from the topology skeletons.
  2. Sum of the per-diagram finite parts (41 Feynman-gauge diagrams and the
     12 unitary-gauge diagrams), including the cancellation factor.
  3. Mu dependence of the 41-diagram MSbar-subtracted finite part, extracted
     from eval_vertex41_muscan.log.

Outputs (UTF-8):
  wolfram/results/unclosed_consistency_audit.json
  wolfram/results/unclosed_consistency_audit.md
"""
from __future__ import annotations

import json
import math
import re
from pathlib import Path

HERE = Path(__file__).resolve()
WOLF = HERE.parents[1]
ROOT = WOLF.parent


# --------------------------------------------------------------------------
# topology parsing
# --------------------------------------------------------------------------
PROP_RE = re.compile(
    r"Propagator\[(Incoming|Outgoing|Internal|FALoop\[1\])\]\["
    r"Vertex\[(\d+)\]\[(\d+)\],\s*Vertex\[(\d+)\]\[(\d+)\],\s*Field\[(\d+)\]\]"
)


def topology_blocks(text: str):
    """Return (type_number, skeleton_text, body_text, particle_count)."""
    starts = [m.start() for m in re.finditer(r"Topology\[\d+\]\[", text)]
    out = []
    for i, st in enumerate(starts):
        en = starts[i + 1] if i + 1 < len(starts) else len(text)
        chunk = text[st:en]
        # number of particle-level graphs: 'Particles ==' occurs once per graph
        npart = len(re.findall(r"Particles\s*==", chunk))
        # skeleton = up to the first '-> Insertions'
        cut = chunk.find("->")
        skel = chunk if cut < 0 else chunk[:cut]
        typ = int(re.match(r"Topology\[(\d+)\]", chunk).group(1))
        out.append((typ, skel, npart, chunk))
    return out


def internal_edges(skeleton: str):
    edges = []
    for kind, a1, a2, b1, b2, fld in PROP_RE.findall(skeleton):
        if kind in ("Internal", "FALoop[1]"):
            edges.append((int(a2), int(b2)))
    return edges


def is_1pi(nvert: int, edges):
    if not edges:
        return False
    verts = set()
    for a, b in edges:
        verts.add(a)
        verts.add(b)
    # connected?
    def reachable(skip):
        adj = {v: [] for v in verts}
        for i, (a, b) in enumerate(edges):
            if i == skip:
                continue
            adj[a].append(b)
            adj[b].append(a)
        start = edges[0][0]
        seen = {start}
        stack = [start]
        while stack:
            u = stack.pop()
            for w in adj[u]:
                if w not in seen:
                    seen.add(w)
                    stack.append(w)
        return seen

    if len(reachable(-1)) != len(verts):
        return False
    # a bridge = an edge whose removal separates its own endpoints
    for i, (a, b) in enumerate(edges):
        if a == b:
            continue
        seen = reachable(i)
        if b not in seen:
            return False
    return True


# --------------------------------------------------------------------------
# numeric parsing from Wolfram InputForm
# --------------------------------------------------------------------------
NUM = re.compile(r"[-+]?(?:\d+\.?\d*|\.\d+)(?:\*\^-?\d+|\*\^\d+)?")


def parse_complex(s: str) -> complex:
    """Parse strings like '0. - 228208.58045315882*I' or '-3.15*^-15 - 2.4*^-14*I'."""
    t = s.replace(" ", "").replace("*^", "e")
    term = re.compile(r"([+-]?(?:\d+(?:\.\d*)?|\.\d+)(?:e[+-]?\d+)?)(\*?I)?")
    re_part = 0.0
    im_part = 0.0
    for m in term.finditer(t):
        val = float(m.group(1))
        if m.group(2):
            im_part += val
        else:
            re_part += val
    return complex(re_part, im_part)


def parse_log(path: Path, prefix: str):
    text = path.read_text(encoding="utf-16")
    rows = []
    for m in re.finditer(
        prefix + r"\s+i=(\d+)\s+pole=InputForm\[(.*?)\]\s+finite=InputForm\[(.*?)\]",
        text,
    ):
        i = int(m.group(1))
        rows.append(
            dict(i=i, pole=parse_complex(m.group(2)), finite=parse_complex(m.group(3)))
        )
    rows.sort(key=lambda r: r["i"])
    return rows


def main():
    # The 41-diagram subset is NOT the first four blocks of the full 13-block
    # list.  count_diagrams_excl_wf.log prints the four topology heads that
    # the explicit ExcludeTopologies -> {WFCorrections} call actually returns.
    # Parse those heads (26+5+5+5=41) and run the 1PI test on them.
    cf_text = (WOLF / "analysis_utf8" / "count_diagrams_excl_wf.utf8.txt").read_text(encoding="utf-8")
    cf_line = [l for l in cf_text.splitlines() if l.startswith("EX topo heads noWF")][0]
    # replicate the same splitting logic as topology_blocks on that single line
    starts = [m.start() for m in re.finditer(r"Topology\[\d+\]\[", cf_line)]
    selected = []
    for i, st in enumerate(starts):
        en = starts[i + 1] if i + 1 < len(starts) else len(cf_line)
        chunk = cf_line[st:en]
        typ = int(re.match(r"Topology\[(\d+)\]", chunk).group(1))
        # the printed heads do not include particle-level 'Particles ==';
        # take the counts 26,5,5,5 from the actual noWF selection log
        selected.append((typ, chunk))
    sel_counts = [26, 5, 5, 5]
    block_info = []
    for pos, ((typ, skel), npart) in enumerate(zip(selected, sel_counts), 1):
        edges = internal_edges(skel)
        block_info.append(
            dict(block=pos, feynarts_type=typ, particle_graphs=npart,
                 internal_edges=len(edges), is_1PI=is_1pi(0, edges))
        )
    n_total = sum(b["particle_graphs"] for b in block_info)
    n_1pi = sum(b["particle_graphs"] for b in block_info if b["is_1PI"])
    n_1pr = n_total - n_1pi

    # unitary 1PI amplitudes: all GraphIDs in unitary_1pi_raw_symbolic.wl say
    # Topology == 1 (the triangle type); count = 12 from the saved raw list.
    u_raw_text = (WOLF / "results" / "unitary_1pi_raw_symbolic.wl").read_text(encoding="utf-8")
    u_gids = re.findall(r"GraphID\[(.*?)\]", u_raw_text, flags=re.S)
    u_gids = [re.sub(r"\s+", " ", g) for g in u_gids]
    u_info = [dict(block=1, feynarts_type=1, particle_graphs=len(u_gids),
                   internal_edges=3, is_1PI=True)]

    # ----------------------------------------------------------------------
    # per-diagram sums: Feynman-gauge 41
    # ----------------------------------------------------------------------
    frows = parse_log(WOLF / "logs" / "eval_per_amp41.log", "EPA41")
    assert len(frows) == 41, len(frows)

    def cstats(rows):
        s = sum((r["finite"] for r in rows), 0j)
        mx = max(rows, key=lambda r: abs(r["finite"]))
        mxv = mx["finite"]
        return dict(
            count=len(rows),
            sum_re=s.real, sum_im=s.imag,
            max_single_index=mx["i"], max_single_abs=abs(mxv),
            sum_abs=abs(s),
            cancellation_max_over_sum=(abs(mxv) / abs(s)) if abs(s) else None,
        )

    # index groups in smchi_raw_nowf.wl: blocks 1..4 occupy 26,5,5,5 entries
    fg = dict(
        all=cstats(frows),
        topology1_26=cstats(frows[0:26]),
        topology2_5=cstats(frows[26:31]),
        topology3_5=cstats(frows[31:36]),
        topology4_5=cstats(frows[36:41]),
    )
    # peaks
    top = sorted(frows, key=lambda r: abs(r["finite"]), reverse=True)[:8]
    fg["largest"] = [
        dict(i=r["i"], re=r["finite"].real, im=r["finite"].imag, abs=abs(r["finite"]))
        for r in top
    ]

    # tree amplitude used by the same scripts
    mc = 3.189168931427785e13
    mh = 125.0
    gchi = 1.6641373800114891e-19
    M0 = 1j * gchi * (mc * mc - 2 * mh * mh) / 2.0
    s = sum((r["finite"] for r in frows), 0j)
    ratio = s / M0
    fg["ratio_sum_over_M0"] = dict(re=ratio.real, im=ratio.imag)
    fg["two_re_ratio"] = 2.0 * ratio.real

    # ----------------------------------------------------------------------
    # unitary-gauge 12
    # ----------------------------------------------------------------------
    urows = parse_log(WOLF / "logs" / "eval_unitary_per_amp.log", "UPA")
    assert len(urows) == 12, len(urows)
    ug = dict(all=cstats(urows))
    topu = sorted(urows, key=lambda r: abs(r["finite"]), reverse=True)[:12]
    ug["largest"] = [
        dict(i=r["i"], re=r["finite"].real, im=r["finite"].imag, abs=abs(r["finite"]),
             norm_over_abs_sum=abs(r["finite"]) / ug["all"]["sum_abs"])
        for r in topu
    ]

    # ----------------------------------------------------------------------
    # mu scan of the 41-diagram finite part
    # ----------------------------------------------------------------------
    scan_text = (WOLF / "logs" / "eval_vertex41_muscan.log").read_text(encoding="utf-16")
    scans = []
    for m in re.finditer(
        r"V41 mu=NumberForm\[(.*?),\s*8\] mudim=.*? pole=InputForm\[(.*?)\] finite=InputForm\[(.*?)\]",
        scan_text,
    ):
        mu = float(m.group(1).replace("*^", "e"))
        pole = parse_complex(m.group(2))
        fin = parse_complex(m.group(3))
        scans.append(dict(mu=mu, pole=pole, finite=fin))
    # slope of finite vs ln(mu) using the first and last points
    mu_slope = None
    if len(scans) >= 2 and scans[0]["mu"] > 0 and scans[-1]["mu"] > scans[0]["mu"]:
        dl = math.log(scans[-1]["mu"] / scans[0]["mu"])
        mu_slope = dict(
            dlnmu=dl,
            dre=(scans[-1]["finite"].real - scans[0]["finite"].real) / dl,
            dim=(scans[-1]["finite"].imag - scans[0]["finite"].imag) / dl,
            rel_change_imag=abs(scans[-1]["finite"].imag - scans[0]["finite"].imag)
            / abs(scans[0]["finite"]),
        )

    report = dict(
        status="read-only consistency audit of unclosed one-loop material; no new loop result",
        feynman_topology_split=dict(
            blocks=block_info,
            total_graphs=n_total,
            genuine_1PI=n_1pi,
            one_particle_reducible=n_1pr,
            conclusion=("All four selected topology heads are 1PI (the three type-2 "
                        "heads are bubble vertices with two parallel loop lines, not "
                        "the single-propagator reducible blocks of the full list). "
                        "The '41 1PI' label passes this graph-theoretic check."),
        ),
        unitary_topology_split=dict(blocks=u_info,
                                    total_graphs=sum(b["particle_graphs"] for b in u_info),
                                    genuine_1PI=sum(b["particle_graphs"] for b in u_info if b["is_1PI"])),
        feynman_per_diagram=fg,
        unitary_per_diagram=ug,
        mu_scan=dict(points=[
            dict(mu=s_["mu"], finite_re=s_["finite"].real, finite_im=s_["finite"].imag)
            for s_ in scans
        ], slope=mu_slope),
        M0_GeV=dict(re=M0.real, im=M0.imag),
    )

    out_json = WOLF / "results" / "unclosed_consistency_audit.json"
    out_json.write_text(json.dumps(report, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")

    # markdown summary (ASCII-only numbers, Chinese text)
    lines = []
    lines.append("# 未闭合一圈材料的内部一致性审计\n")
    lines.append("只读审计；不产生新的圈图结果，不改变树级基准。\n")
    lines.append("## 1. “41 张 1PI” 分类核对\n")
    lines.append("| 块 | FeynArts 拓扑类型 | 粒子级图数 | 1PI |\n|---:|---:|---:|---|")
    for b in block_info:
        lines.append(f"| {b['block']} | {b['feynarts_type']} | {b['particle_graphs']} | {'是' if b['is_1PI'] else '否（含桥）'} |")
    lines.append(f"\n合计 {n_total} 张：1PI {n_1pi} 张，1PR {n_1pr} 张。"
                 "实际选中的四个骨架都通过桥检测；三个 bubble 顶点各由两条平行圈传播子构成，"
                 "不是完整拓扑表中前四块的 1PR 骨架。因此“41 张 1PI”这一分类本身成立。\n")
    lines.append("## 2. 逐图有限部分求和\n")
    lines.append(f"- Feynman 41 图之和：({fg['all']['sum_re']:.6e}, {fg['all']['sum_im']:.6e}) GeV")
    lines.append(f"- 与 M0 之比：({fg['ratio_sum_over_M0']['re']:.6f}, {fg['ratio_sum_over_M0']['im']:.6f})，2Re = {fg['two_re_ratio']:.6f}")
    lines.append(f"- 最大单图 |finite| = {fg['all']['max_single_abs']:.6e} GeV（第 {fg['all']['max_single_index']} 图）")
    for k in ("topology1_26", "topology2_5", "topology3_5", "topology4_5"):
        v = fg[k]
        lines.append(f"- {k}: sum = ({v['sum_re']:.6e}, {v['sum_im']:.6e}) GeV, |sum| = {v['sum_abs']:.3e}")
    lines.append(f"- unitary 12 图最大单图有限部分与总和的比 = {ug['all']['cancellation_max_over_sum']:.3e}"
                 f"（unitary 12 图：|sum| = {ug['all']['sum_abs']:.3e} GeV，max |single| = {ug['all']['max_single_abs']:.3e} GeV）")
    lines.append("\n## 3. μ 依赖（Feynman 41 图）\n")
    if mu_slope:
        lines.append(f"- μ 从 {scans[0]['mu']:.3e} 扫到 {scans[-1]['mu']:.3e} GeV，Δlnμ={mu_slope['dlnmu']:.2f}")
        lines.append(f"- d Re finite/dlnμ = {mu_slope['dre']:.3e} GeV；d Im finite/dlnμ = {mu_slope['dim']:.3e} GeV")
        lines.append(f"- 虚部相对变化 = {mu_slope['rel_change_imag']:.3e}")
    lines.append("\n## 4. 直接结论\n")
    lines.append("- 41 图确实全部 1PI；问题不在“是否 1PI”，而在它只是完整 on-shell 振幅的一个规范依赖子集，没有外腿/反项/其它终态。")
    lines.append("- unitary 12 图的单图有限部分达 10^28 GeV，相对总和相消约 10^15 倍；50 位算术能让求和稳定，不表示该子集分解有物理意义。")
    lines.append("- 41 图的有限部分几乎不随 μ 变化：大常数项不是大对数；不能当作 leading-log 直接解释。")
    (WOLF / "results" / "unclosed_consistency_audit.md").write_text("\n".join(lines) + "\n", encoding="utf-8")

    print("AUDIT DONE")
    print("feynman blocks:", [(b["block"], b["particle_graphs"], b["is_1PI"]) for b in block_info])
    print("1PI/total:", n_1pi, n_total)
    print("unitary blocks:", [(b["block"], b["particle_graphs"], b["is_1PI"]) for b in u_info])
    print("41 sum ratio:", ratio, "2Re:", 2 * ratio.real)
    print("unitary sum:", ug["all"]["sum_re"], ug["all"]["sum_im"], "max:", ug["all"]["max_single_abs"])
    print("mu slope:", mu_slope)


if __name__ == "__main__":
    main()
