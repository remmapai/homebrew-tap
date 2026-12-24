#!/usr/bin/env python3
"""Check every formula's source tarball: the URL must download and its SHA256 must match the formula."""
import hashlib
import re
import sys
import subprocess
from pathlib import Path

root = Path(__file__).resolve().parent.parent
failures = 0
formulas = sorted((root / "Formula").glob("*.rb"))
if not formulas:
    print("no formulas found")
    sys.exit(1)
for f in formulas:
    text = f.read_text(encoding="utf-8")
    url = re.search(r'^\s*url\s+"([^"]+)"', text, re.M)
    sha = re.search(r'^\s*sha256\s+"([0-9a-f]{64})"', text, re.M)
    if not url or not sha:
        print(f"FAIL {f.name}: missing url or sha256")
        failures += 1
        continue
    proc = subprocess.run(
        ["/usr/bin/curl", "-fsSL", "--max-time", "60", "-A", "remmap-homebrew-tap-ci", url.group(1)],
        capture_output=True,
    )
    if proc.returncode != 0:
        print(f"FAIL {f.name}: download error (curl exit {proc.returncode})")
        failures += 1
        continue
    data = proc.stdout
    digest = hashlib.sha256(data).hexdigest()
    ok = digest == sha.group(1)
    failures += 0 if ok else 1
    print(f"{'OK  ' if ok else 'FAIL'} {f.name}: {len(data)} bytes sha256 {digest}")
sys.exit(1 if failures else 0)
