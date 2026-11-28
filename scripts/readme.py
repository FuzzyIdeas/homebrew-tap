#!/usr/bin/env python3
"""Write README.md from the casks in Casks/ and the icons in icons/.

Apps are listed in the order of the lowtechguys.com homepage. A cask missing
from ORDER is added at the end, so a new app never drops out of the README.
"""

import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

ORDER = [
    "rcmd", "clop", "lunar", "cling", "keylume", "pipiri", "crank", "barglider",
    "startupfolder", "istherenet", "muskey", "music-decoy", "zoomhider",
    "studioicc", "yellowdot", "limba", "meander",
]

NOTES = {
    "lunar": "This cask installs the 7.0 betas. The `lunar` cask from Homebrew's main repository keeps the stable version.",
    "music-decoy": "Music Decoy has no window or menu, so the uninstall command is also the easiest way to quit it.",
}


def read_cask(path: Path) -> dict:
    s = path.read_text()

    def g(pattern: str) -> str | None:
        m = re.search(pattern, s, re.M)
        return m[1] if m else None

    return {
        "token": path.stem,
        "name": g(r'^  name "([^"]+)"'),
        "desc": g(r'^  desc "([^"]+)"'),
        "home": g(r'^  homepage "([^"]+)"'),
        "cli": g(r'target: "([^"]+)"'),
    }


def anchor(name: str) -> str:
    return re.sub(r"[^a-z0-9 -]", "", name.lower()).replace(" ", "-")


def main() -> None:
    casks = {p.stem: read_cask(p) for p in (ROOT / "Casks").glob("*.rb")}
    tokens = [t for t in ORDER if t in casks] + sorted(t for t in casks if t not in ORDER)
    apps = [casks[t] for t in tokens]

    out = [
        "# The Low Tech Guys Homebrew tap",
        "",
        "Homebrew casks for every app made by [The Low Tech Guys](https://lowtechguys.com). "
        "The casks are updated every hour from each app's update feed.",
        "",
        "<table>",
    ]
    for i in range(0, len(apps), 6):
        out.append("<tr>")
        for c in apps[i : i + 6]:
            out.append(
                f'<td align="center" width="120"><a href="#{anchor(c["name"])}">'
                f'<img src="icons/{c["token"]}.png" width="64"><br><b>{c["name"]}</b></a></td>'
            )
        out.append("</tr>")
    out += [
        "</table>",
        "",
        "## Commands",
        "",
        "Each app below lists four commands:",
        "",
        "- **Install** copies the app into `/Applications`.",
        "- **Upgrade** installs the newest version. The apps also update themselves through Sparkle, "
        "which is why the command needs `--greedy`.",
        "- **Uninstall** quits the app and removes it.",
        "- **Zap** removes the app together with its settings, caches and logs.",
        "",
    ]
    for c in apps:
        t = c["token"]
        full = f"fuzzyideas/tap/{t}"
        site = c["home"].split("//")[1].rstrip("/")
        out += [
            f'## {c["name"]}',
            "",
            f'<img src="icons/{t}.png" width="96" align="right">',
            "",
            f'{c["desc"]}. [{site}]({c["home"]})',
            "",
        ]
        if t in NOTES:
            out += [NOTES[t], ""]
        if c["cli"]:
            out += [f'The command line tool gets linked as `{c["cli"]}`.', ""]
        out += [
            "```sh",
            f"brew install {full}",
            f"brew upgrade --greedy {full}",
            f"brew uninstall {full}",
            f"brew uninstall --zap {full}",
            "```",
            "",
        ]
    (ROOT / "README.md").write_text("\n".join(out))


if __name__ == "__main__":
    main()
