#!/usr/bin/env python3
"""Update Formula/remmap.rb to the latest stable remmapai/remmap release.

Reads the latest GitHub release, downloads its tag tarball, computes the SHA256,
and rewrites only the url, sha256, and version lines of the formula test.
The formula is written only after the new content passes its own checks.
Prints "changed" or "unchanged". Exit code 1 means the update was refused.
Standard library only. Does not commit or push.
"""
from __future__ import annotations

import hashlib
import json
import os
import re
import sys
import subprocess
from pathlib import Path

REPO = "remmapai/remmap"
FORMULA = Path(__file__).resolve().parent.parent / "Formula" / "remmap.rb"
TAG_RE = re.compile(r"^v(\d+)\.(\d+)\.(\d+)$")
URL_TMPL = "https://github.com/remmapai/remmap/archive/refs/tags/v{version}.tar.gz"
UA = "remmap-homebrew-tap-updater"


def fetch(url: str, token: str | None = None) -> bytes:
    # curl uses the system trust store, so this works the same on macOS and on CI runners.
    cmd = ["/usr/bin/curl", "-fsSL", "--max-time", "60", "-A", UA, "-H", "Accept: application/vnd.github+json"]
    if token and url.startswith("https://api.github.com/"):
        cmd += ["-H", f"Authorization: Bearer {token}"]
    proc = subprocess.run(cmd + [url], capture_output=True)
    if proc.returncode != 0:
        raise SystemExit(f"refused: download failed for {url} (curl exit {proc.returncode})")
    return proc.stdout


def vkey(v: str) -> tuple[int, ...]:
    return tuple(int(x) for x in v.split("."))


def latest_release() -> str:
    data = json.loads(fetch(f"https://api.github.com/repos/{REPO}/releases/latest", os.environ.get("GITHUB_TOKEN")))
    tag = str(data.get("tag_name", ""))
    if data.get("draft") or data.get("prerelease"):
        raise SystemExit(f"refused: latest release {tag!r} is a draft or prerelease")
    if not TAG_RE.match(tag):
        raise SystemExit(f"refused: latest release tag {tag!r} is not a stable vX.Y.Z tag")
    return tag[1:]


def current_version(text: str) -> str:
    m = re.search(r'^  url "https://github\.com/remmapai/remmap/archive/refs/tags/v(\d+\.\d+\.\d+)\.tar\.gz"$', text, re.M)
    if not m:
        raise SystemExit("refused: could not read the current remmap version from Formula/remmap.rb")
    return m.group(1)


def render(text: str, old: str, new: str, sha: str) -> str:
    out, n_url = re.subn(r'^  url "https://github\.com/remmapai/remmap/archive/refs/tags/v' + re.escape(old) + r'\.tar\.gz"$',
                         f'  url "{URL_TMPL.format(version=new)}"', text, flags=re.M)
    out, n_sha = re.subn(r'^  sha256 "[0-9a-f]{64}"$', f'  sha256 "{sha}"', out, flags=re.M)
    out, n_test = re.subn(r'assert_match "remmap ' + re.escape(old) + r'"', f'assert_match "remmap {new}"', out)
    if (n_url, n_sha) != (1, 1) or n_test > 1:
        raise SystemExit(f"refused: unexpected formula layout (url={n_url}, sha256={n_sha}, test={n_test})")
    return out


def verify(text: str, version: str, sha: str) -> None:
    if f'  url "{URL_TMPL.format(version=version)}"' not in text:
        raise SystemExit("refused: updated formula URL does not match the release")
    if f'  sha256 "{sha}"' not in text:
        raise SystemExit("refused: updated formula sha256 does not match the download")
    if f'assert_match "remmap {version}"' not in text and 'assert_match "remmap #{version}"' not in text and "assert_match \"remmap " in text:
        raise SystemExit("refused: formula test still expects the old version")
    if current_version(text) != version:
        raise SystemExit("refused: updated formula version does not match the release")


def main() -> int:
    text = FORMULA.read_text(encoding="utf-8")
    old = current_version(text)
    new = latest_release()
    if vkey(new) < vkey(old):
        print(f"unchanged: formula {old} is newer than latest release {new}")
        return 0
    data = fetch(URL_TMPL.format(version=new))
    if len(data) < 1000 or data[:2] != b"\x1f\x8b":
        raise SystemExit("refused: downloaded tarball is not a gzip archive")
    sha = hashlib.sha256(data).hexdigest()
    if new == old:
        m = re.search(r'^  sha256 "([0-9a-f]{64})"$', text, re.M)
        if m and m.group(1) == sha and (f'assert_match "remmap {old}"' in text or 'assert_match "remmap #{version}"' in text):
            print(f"unchanged: formula already at {old} with matching sha256")
            return 0
        # Same version but the recorded hash or test string drifted: repair it.
    updated = render(text, old, new, sha)
    verify(updated, new, sha)
    # Re-download once and confirm the hash is stable before writing.
    if hashlib.sha256(fetch(URL_TMPL.format(version=new))).hexdigest() != sha:
        raise SystemExit("refused: tarball hash changed between downloads")
    FORMULA.write_text(updated, encoding="utf-8")
    print(f"changed: remmap {old} -> {new} sha256 {sha}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
