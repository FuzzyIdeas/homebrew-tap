#!/usr/bin/env python3
"""Bring every cask in Casks/ up to the newest stable release.

For each cask, the source of truth is its livecheck block:
  - strategy :sparkle      -> the first appcast item, skipping items with a
                              sparkle:channel when the livecheck block does
  - strategy :github_latest -> the latest GitHub release of the repo in `url`

When the version differs, the DMG is downloaded, checked against the size in
the appcast, hashed, and the cask's `version`, `sha256` and `depends_on macos`
lines are rewritten. Nothing else in the file is touched.

Exits non-zero when any cask fails, so the workflow run turns red and GitHub
sends an email.

Usage: scripts/bump.py [--dry-run] [cask ...]
"""

import hashlib
import json
import os
import re
import sys
import urllib.request
import xml.etree.ElementTree as ET
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
CASKS = ROOT / "Casks"
SPARKLE = "{http://www.andymatuschak.org/xml-namespaces/sparkle}"
UA = "homebrew-tap-bump/1.0"

# Homebrew only names major macOS releases.
MACOS = {
    "11": "big_sur",
    "12": "monterey",
    "13": "ventura",
    "14": "sonoma",
    "15": "sequoia",
    "26": "tahoe",
}


def fetch(url: str) -> bytes:
    headers = {"User-Agent": UA}
    token = os.environ.get("GITHUB_TOKEN")
    if token and url.startswith("https://api.github.com/"):
        headers["Authorization"] = f"Bearer {token}"
    req = urllib.request.Request(url, headers=headers)
    with urllib.request.urlopen(req, timeout=300) as r:
        return r.read()


def field(item: ET.Element, enclosure: ET.Element | None, name: str) -> str | None:
    el = item.find(SPARKLE + name)
    if el is not None and el.text:
        return el.text.strip()
    if enclosure is not None:
        return enclosure.get(SPARKLE + name)
    return None


def latest_sparkle(appcast_url: str, stable_only: bool) -> dict:
    root = ET.fromstring(fetch(appcast_url))
    for item in root.iter("item"):
        if stable_only and item.find(SPARKLE + "channel") is not None:
            continue
        enc = item.find("enclosure")
        if enc is None:
            continue
        version = field(item, enc, "shortVersionString") or field(item, enc, "version")
        return {
            "version": version,
            "url": enc.get("url"),
            "length": int(enc.get("length") or 0),
            "min_os": field(item, enc, "minimumSystemVersion"),
        }
    raise RuntimeError(f"no usable item in {appcast_url}")


def latest_github(repo_url: str) -> dict:
    m = re.search(r"github\.com/([^/]+/[^/]+?)(?:\.git)?(?:/|$)", repo_url)
    if not m:
        raise RuntimeError(f"not a GitHub URL: {repo_url}")
    rel = json.loads(fetch(f"https://api.github.com/repos/{m[1]}/releases/latest"))
    return {"version": rel["tag_name"].lstrip("v"), "url": None, "length": 0, "min_os": None}


def interpolate(template: str, version: str) -> str:
    return template.replace("#{version}", version)


def bump(path: Path, dry_run: bool) -> str:
    text = path.read_text()
    version = re.search(r'^  version "([^"]+)"$', text, re.M)[1]
    url_template = re.search(r'^  url "([^"]+)"', text, re.M)[1]
    livecheck = re.search(r"^  livecheck do\n(.*?)^  end$", text, re.M | re.S)
    if not livecheck:
        return "skipped (no livecheck)"
    block = livecheck[1]
    if "strategy :sparkle" in block:
        appcast = re.search(r'url "([^"]+)"', block)[1]
        # A cask whose livecheck keeps only items without a channel follows
        # stable releases; any other cask takes the newest item, beta or not.
        latest = latest_sparkle(appcast, stable_only="channel.nil?" in block)
    elif "strategy :github_latest" in block:
        latest = latest_github(url_template)
    else:
        return "skipped (unknown livecheck strategy)"

    new_version = latest["version"]
    if not new_version:
        raise RuntimeError("latest release has no version")
    if new_version == version:
        return f"up to date ({version})"

    download = interpolate(url_template, new_version)
    if latest["url"] and latest["url"] != download:
        raise RuntimeError(
            f"appcast URL {latest['url']} does not match the cask URL {download}; "
            "update the url line by hand"
        )

    data = fetch(download)
    if latest["length"] and len(data) != latest["length"]:
        raise RuntimeError(f"downloaded {len(data)} bytes, appcast says {latest['length']}")
    sha = hashlib.sha256(data).hexdigest()

    text = re.sub(r'^  version "[^"]+"$', f'  version "{new_version}"', text, count=1, flags=re.M)
    text = re.sub(r'^  sha256 "[^"]+"$', f'  sha256 "{sha}"', text, count=1, flags=re.M)

    note = ""
    if latest["min_os"]:
        major = latest["min_os"].split(".")[0]
        # Big Sur is the oldest macOS that Homebrew supports, so anything at or
        # below it is the plain `depends_on :macos` that `brew style` asks for.
        name = "big_sur" if major.isdigit() and int(major) <= 11 else MACOS.get(major)
        if name:
            line = "  depends_on :macos" if name == "big_sur" else f"  depends_on macos: :{name}"
            text = re.sub(r"^  depends_on (?:macos: :\w+|:macos)$", line, text, count=1, flags=re.M)
        else:
            note = f" (minimum macOS {latest['min_os']} has no Homebrew name yet, depends_on left as is)"

    if not dry_run:
        path.write_text(text)
    return f"{version} -> {new_version}{note}"


def main() -> int:
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    dry_run = "--dry-run" in sys.argv
    paths = [CASKS / f"{a}.rb" for a in args] if args else sorted(CASKS.glob("*.rb"))
    failed = []
    bumped = []
    for path in paths:
        try:
            result = bump(path, dry_run)
            if "->" in result:
                bumped.append(f"{path.stem} {result.split(' -> ')[1].split(' ')[0]}")
            print(f"{path.stem}: {result}")
        except Exception as e:  # noqa: BLE001
            failed.append(path.stem)
            print(f"{path.stem}: FAILED: {e}", file=sys.stderr)

    out = os.environ.get("GITHUB_OUTPUT")
    if out:
        with open(out, "a") as f:
            f.write(f"bumped={', '.join(bumped)}\n")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
