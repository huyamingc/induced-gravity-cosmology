#!/usr/bin/env python3
import os, sys, time, threading, urllib.request
from pathlib import Path

URL = "https://files.wolframcdn.com/packages/winget/15.0.0.0/WolframEngine_15.0.0_WIN.zip"
TOTAL = 3063249725
N = 12
DEST = Path(os.environ.get("TEMP", ".")) / "WolframEngine_15.0.0_WIN.zip"

# Remove previous partial single-connection file and stale parts.
if DEST.exists():
    DEST.unlink()
parts = [DEST.with_suffix(f".part{i}") for i in range(N)]
for p in parts:
    if p.exists(): p.unlink()

counter = {"n": 0}
lock = threading.Lock()
done_flag = threading.Event()

def progress():
    while not done_flag.wait(5):
        with lock:
            n = counter["n"]
        print(f"{n/1e6:8.1f} MB / {TOTAL/1e6:.0f} MB", flush=True)

def worker(i):
    start = TOTAL * i // N
    end = TOTAL * (i + 1) // N - 1
    pos = start
    part = parts[i]
    attempt = 0
    while pos <= end:
        try:
            req = urllib.request.Request(URL, headers={"Range": f"bytes={pos}-{end}", "User-Agent": "curl/8"})
            with urllib.request.urlopen(req, timeout=120) as r, open(part, "ab") as f:
                if r.status not in (200, 206):
                    raise RuntimeError(f"status {r.status}")
                while True:
                    buf = r.read(1 << 20)
                    if not buf: break
                    f.write(buf)
                    pos += len(buf)
                    with lock: counter["n"] += len(buf)
        except Exception as e:
            attempt += 1
            print(f"part {i}: retry {attempt}: {e}", flush=True)
            if attempt > 20: raise
            time.sleep(min(30, 2 * attempt))

if __name__ == "__main__":
    t0 = time.time()
    th = threading.Thread(target=progress, daemon=True); th.start()
    threads = [threading.Thread(target=worker, args=(i,)) for i in range(N)]
    for t in threads: t.start()
    for t in threads: t.join()
    done_flag.set()
    # concatenate parts
    with open(DEST, "wb") as out:
        for p in parts:
            with open(p, "rb") as inp:
                while True:
                    b = inp.read(1 << 20)
                    if not b: break
                    out.write(b)
    for p in parts: p.unlink()
    print(f"WROTE {DEST} {DEST.stat().st_size} in {time.time()-t0:.1f}s", flush=True)
