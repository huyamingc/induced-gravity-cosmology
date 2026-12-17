#!/usr/bin/env python3
"""Extract one-loop pole / mu-slope data for the 41-diagram vertex and compare RG bookkeeping.

Type: AUDIT
Inputs: wolfram/logs/eval_vertex41_muscan.log, wolfram/logs/se_h_cov_deriv.log
Output: scripts/single_log_rg_check.json
"""
import json
import math
import re
from pathlib import Path


def parse_complex(text: str) -> complex:
    t = text.replace(" ", "").replace("*^", "e").replace("*I", "I")
    # Split on + or - signs that are not part of an exponent
    terms = re.findall(r"[+-]?[^+-]+", t)
    re_part = 0.0
    im_part = 0.0
    for term in terms:
        if term.endswith("I"):
            im_part += float(term[:-1])
        else:
            re_part += float(term)
    return complex(re_part, im_part)


log = Path("wolfram/logs/eval_vertex41_muscan.log").read_text(encoding="utf-16")
records = []
for m in re.finditer(
    r"V41 mu=NumberForm\[(.*?), 8\] mudim=.*? pole=InputForm\[(.*?)\] finite=InputForm\[(.*?)\] ratio_b=InputForm\[(.*?)\]",
    log,
):
    mu = float(m.group(1).replace("*^", "e"))
    pole = parse_complex(m.group(2))
    finite = parse_complex(m.group(3))
    ratio = parse_complex(m.group(4))
    records.append({"mu": mu, "pole": pole, "finite": finite, "ratio": ratio})
records.sort(key=lambda r: r["mu"])
if len(records) < 2:
    raise SystemExit("could not parse V41 records")

mchi = 3.189168931427785e13
first = records[0]
last = min(records, key=lambda r: abs(math.log(r["mu"] / mchi)))
dlnmu = math.log(last["mu"] / first["mu"])
slope_finite = (last["finite"] - first["finite"]) / dlnmu
slope_ratio = (last["ratio"] - first["ratio"]) / dlnmu
P = records[0]["pole"]
M0_imag = 84628029.61894839  # i M0 = i gchi (mc^2 - 2mh^2)/2
P_over_M0 = P.imag / M0_imag

# Gauge couplings from the same numerical input as the amplitude scripts.
e = 0.31345100004952897
sw = 0.4834243823203631
cw = 0.8753861242778386
g2 = e / sw
g1 = e / cw
g2sq_over_16pi2 = g2**2 / (16 * math.pi**2)
g1sq_over_16pi2 = g1**2 / (16 * math.pi**2)

# H self-energy derivative values (d(i Pi_H)/ds) from se_h_cov_deriv.log
se_h = {
    "mu_125": complex(-4.8769027786221444e-5, 0.028618317832354016),
    "mu_mchi": complex(-4.8769027786221444e-5, 0.7723048055863616),
    "pole": complex(0.0, 0.01415733850833093),
}
slope_H = (se_h["mu_mchi"].imag - se_h["mu_125"].imag) / dlnmu

out = {
    "vertex41_mu_records": [
        {
            "mu": r["mu"],
            "pole": [r["pole"].real, r["pole"].imag],
            "finite": [r["finite"].real, r["finite"].imag],
            "ratio": [r["ratio"].real, r["ratio"].imag],
        }
        for r in records
    ],
    "vertex41_pole_GeV": [P.real, P.imag],
    "M0_imag_GeV": M0_imag,
    "pole_over_M0": P_over_M0,
    "vertex41_d_finite_dlnmu": [slope_finite.real, slope_finite.imag],
    "vertex41_d_ratio_dlnmu": [slope_ratio.real, slope_ratio.imag],
    "two_times_pole_imag_GeV": 2 * P.imag,
    "ratio_slope_from_2P_over_M0": 2 * P.imag / M0_imag,
    "g2sq_over_16pi2": g2sq_over_16pi2,
    "g1sq_over_16pi2": g1sq_over_16pi2,
    "pole_over_M0_divided_by_g2sq_over_16pi2": P_over_M0 / g2sq_over_16pi2,
    "H_selfenergy_deriv_pole": [se_h["pole"].real, se_h["pole"].imag],
    "H_selfenergy_d_deriv_dlnmu": slope_H,
    "H_selfenergy_two_pole": 2 * se_h["pole"].imag,
    "checks": {
        "vertex_d_finite_equals_2P": abs(slope_finite.imag - 2 * P.imag) / abs(2 * P.imag),
        "H_slope_equals_2P": abs(slope_H - 2 * se_h["pole"].imag) / abs(2 * se_h["pole"].imag),
        "vertex_ratio_slope_equals_2P_over_M0": abs(slope_ratio.real - 2 * P.imag / M0_imag) / abs(2 * P.imag / M0_imag),
    },
    "interpretation": "The 41-diagram vertex has a UV pole P and d(finite)/dlnmu = 2P (checked). Its ratio to the tree amplitude is P/M0 = -0.0026966, numerically close to -g2^2/(16pi^2) = -0.0026623 (about 1.3% difference). The H self-energy derivative has pole 0.0141573 i and the same 2P slope relation. These are Feynman-gauge partial quantities; without the complete counterterm/LSZ combination they do not yet determine a gauge-invariant operator anomalous dimension. The ~2.7e-3 pole ratio is the one-loop RG scale coefficient seen in the 41-diagram subset."
}
Path("scripts/single_log_rg_check.json").write_text(json.dumps(out, ensure_ascii=False, indent=2), encoding="utf-8")
print("records parsed:", len(records))
print("P/M0 =", P_over_M0)
print("g2^2/(16pi^2) =", g2sq_over_16pi2, " ratio =", P_over_M0 / g2sq_over_16pi2)
print("vertex dF/dlnmu =", slope_finite, " 2P =", 2 * P.imag)
print("checks =", out["checks"])
print("H slope =", slope_H, " 2 P_H =", 2 * se_h["pole"].imag)
