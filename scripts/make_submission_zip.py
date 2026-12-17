#!/usr/bin/env python3
"""Build the minimal EPJC source zip from the active v3 manuscript."""
import hashlib
import zipfile
from pathlib import Path

root = Path(__file__).resolve().parent.parent
outdir = root / "submission"
outdir.mkdir(exist_ok=True)
zip_path = outdir / "EPJC_v3_source_2026-12-17.zip"
files = [Path("main.tex"), Path("main.pdf"), Path("sn-jnl.cls"),
         Path("sn-mathphys-num.bst")]
files += sorted(Path("figures").glob("*.pdf"))
with zipfile.ZipFile(zip_path, "w", zipfile.ZIP_DEFLATED) as z:
    for f in files:
        z.write(root / f, str(f).replace("\\", "/"))
print("wrote", zip_path, zip_path.stat().st_size, "bytes")
print("sha256", hashlib.sha256(zip_path.read_bytes()).hexdigest())
with zipfile.ZipFile(zip_path) as z:
    for i in z.infolist():
        print(i.filename, i.file_size)
