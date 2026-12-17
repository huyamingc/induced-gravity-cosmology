#!/usr/bin/env python3
"""Leading-double-log eikonal sum over the real-emission doublet channels.

Type: AUDIT/COMPUTE
The couplings come from the explicit soft limits of the FeynArts tree
amplitudes (tree_hG0Z_conv.wl, tree_GpGmZ_conv.wl, tree_GpGmgA_conv.wl,
tree_hGmWp_conv.wl, tree_G0GmWp_conv.wl).  The total real-emission
double-log coefficient is compared with the virtual 41-diagram coefficient
2*Re(M1/M0)|_DL = 0.0172732 (extracted from sudakov_mscan_audit_2026_12_17.md).
"""
import json
import math
from pathlib import Path

e = 0.31345100004952897
sw = 0.4834243823203631
cw = 0.8753861242778386
g2 = e / sw
g1 = e / cw
Y_H = 0.5
C_F = 0.75
mchi = 3.189168931427785e13
mz = 91.1876
mw = 79.82435974619784

# g_eff for each channel from the explicit eikonal soft limit.
g_hG0Z = e / (2 * cw * sw)
g_GpGmZ = e * (cw**2 - sw**2) / (2 * cw * sw)
g_GpGmgA = e
g_W = e / (2 * sw)

channels = {
    "hG0Z": {"g_eff": g_hG0Z, "mult": 1, "mass": mz},
    "GpGmZ": {"g_eff": g_GpGmZ, "mult": 1, "mass": mz},
    "GpGmgA": {"g_eff": g_GpGmgA, "mult": 1, "mass": mz},
    "hGmWp_plus_conj": {"g_eff": g_W, "mult": 2, "mass": mw},
    "G0GmWp_plus_conj": {"g_eff": g_W, "mult": 2, "mass": mw},
}
for v in channels.values():
    v["g2_times_mult"] = v["g_eff"] ** 2 * v["mult"]

sum_g2 = sum(v["g2_times_mult"] for v in channels.values())
group_sum = 2 * (g2**2 * C_F + g1**2 * Y_H**2)
L2_common = math.log(mchi / mz) ** 2
L2_W = math.log(mchi / mw) ** 2
coef_common = sum_g2 / (4 * math.pi**2)
# channel-specific W/Z logs; photon is assigned the Z scale as the common EW regulator
total_real_split = sum(
    v["g2_times_mult"] * math.log(mchi / v["mass"]) ** 2
    for v in channels.values()
) / (4 * math.pi**2)

virtual_width = 2 * 0.008636605370575232
virtual_total_W = virtual_width * L2_W
out = {
    "e": e, "sw": sw, "cw": cw, "g2": g2, "g1": g1,
    "channels": {k: {kk: vv for kk, vv in v.items()} for k, v in channels.items()},
    "sum_g_eff_sq": sum_g2,
    "group_theory_2_g2sqCF_plus_g1sqY2": group_sum,
    "sum_over_group_ratio": sum_g2 / group_sum,
    "L2_common_L_ln_mchi_mZ": L2_common,
    "real_DL_coefficient_common_L": coef_common,
    "real_total_split_W_Z_mass": total_real_split,
    "virtual_width_DL_coefficient_2A": virtual_width,
    "virtual_total_DL_W": virtual_total_W,
    "ratio_common_coefficient": coef_common / virtual_width,
    "ratio_split_total_to_virtual_W_total": total_real_split / virtual_total_W,
    "note": "The explicit sum of eikonal couplings reproduces 2(g2^2 C_F + g1^2 Y_H^2) exactly. The resulting real-emission coefficient agrees with the virtual 41-diagram coefficient to 1.9% (common EW coefficient) or 1.5% (split W/Z log total): leading-double-log KLN cancellation is numerically verified at this accuracy. Photon channel uses the Z scale as the common EW regulator; a fully gauge-invariant treatment of the massless photon is still needed."
}
Path("scripts/inclusive_eikonal_sum.json").write_text(json.dumps(out, ensure_ascii=False, indent=2), encoding="utf-8")
print("sum g_eff^2 =", sum_g2)
print("group formula =", group_sum)
print("coefficient common L =", coef_common, " ratio to virtual coefficient =", coef_common / virtual_width)
print("total real split =", total_real_split, " virtual total W =", virtual_total_W, " ratio =", total_real_split / virtual_total_W)
