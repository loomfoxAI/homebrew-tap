#!/usr/bin/env python3
"""Writes Casks/loomfox.rb and Formula/loomfox-cli.rb for a Loomfox release.

    scripts/bump.py 0.1.1                     # reads the release's SHA256SUMS from GitHub
    scripts/bump.py 0.1.1 --sums SHA256SUMS   # or from a file

The cask needs Loomfox-<v>-macos-{arm64,x86_64}.zip in the sums. The formula uses
loomfox-cli-<v>-macos-{arm64,x86_64}.tar.gz when the release has them; a release without them
(0.1.0) installs the command out of the app zip instead. Prints "unchanged" when the files
already say this version.
"""
import argparse
import pathlib
import re
import sys
import urllib.request

REPO = "loomfoxAI/loomfox"
ROOT = pathlib.Path(__file__).resolve().parent.parent
ARCHS = {"arm64": "arm", "x86_64": "intel"}

CASK = '''cask "loomfox" do
  arch arm: "arm64", intel: "x86_64"

  version "{version}"
  sha256 arm:   "{zip_arm64}",
         intel: "{zip_x86_64}"

  url "https://github.com/{repo}/releases/download/v#{{version}}/Loomfox-#{{version}}-macos-#{{arch}}.zip",
      verified: "github.com/{repo}/"
  name "Loomfox"
  desc "Run teams of AI bots on Claude Code, Codex and other coding agents"
  homepage "https://loomfox.si/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Loomfox.app"
  binary "#{{appdir}}/Loomfox.app/Contents/Resources/bin/loomfox"

  uninstall quit: "si.loomfox.app"

  # Your companies, workers and projects in ~/loomfox are never touched.
  zap trash: [
    "~/Library/Application Support/Loomfox",
    "~/Library/Preferences/si.loomfox.app.plist",
    "~/Library/Saved Application State/si.loomfox.app.savedState",
  ]
end
'''

FORMULA = '''class LoomfoxCli < Formula
  desc "Command-line tool for Loomfox: companies, bots, tasks and agents"
  homepage "https://loomfox.si/"
  license any_of: ["MIT", "Apache-2.0"]

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/{repo}/releases/download/v{version}/{file_arm64}"
      sha256 "{sha_arm64}"
    end
    on_intel do
      url "https://github.com/{repo}/releases/download/v{version}/{file_x86_64}"
      sha256 "{sha_x86_64}"
    end
  end
{linux}
  def install
    bin.install {install}
  end

  test do
    assert_match version.to_s, shell_output("#{{bin}}/loomfox --version")
  end
end
'''


def sums_from(text):
    sums = {}
    for line in text.splitlines():
        parts = line.split()
        if len(parts) == 2 and re.fullmatch(r"[0-9a-f]{64}", parts[0]):
            sums[parts[1].lstrip("*")] = parts[0]
    return sums


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("version")
    parser.add_argument("--sums", help="a SHA256SUMS file (default: the release's, from GitHub)")
    args = parser.parse_args()
    version = args.version.removeprefix("v")
    if not re.fullmatch(r"\d+\.\d+\.\d+", version):
        sys.exit(f"Not a version: {args.version}")
    if args.sums:
        text = pathlib.Path(args.sums).read_text()
    else:
        url = f"https://github.com/{REPO}/releases/download/v{version}/SHA256SUMS"
        with urllib.request.urlopen(url, timeout=30) as response:
            text = response.read().decode()
    sums = sums_from(text)

    zips = {arch: f"Loomfox-{version}-macos-{arch}.zip" for arch in ARCHS}
    missing = [name for name in zips.values() if name not in sums]
    if missing:
        sys.exit(f"SHA256SUMS for {version} lists no {', '.join(missing)}")
    tars = {arch: f"loomfox-cli-{version}-macos-{arch}.tar.gz" for arch in ARCHS}
    if all(name in sums for name in tars.values()):
        files, path = tars, "loomfox"
    else:
        # No command-only tarballs in this release: take the command out of the app zip.
        files, path = zips, "Contents/Resources/bin/loomfox"
    # Linux: the release's tarball holds the command next to the app.
    linux_name = f"Loomfox-{version}-linux-x86_64.tar.gz"
    linux = ""
    if linux_name in sums:
        linux = f'''
  on_linux do
    on_intel do
      url "https://github.com/{REPO}/releases/download/v{version}/{linux_name}"
      sha256 "{sums[linux_name]}"
    end
  end
'''

    cask = CASK.format(version=version, repo=REPO, **{f"zip_{a}": sums[zips[a]] for a in ARCHS})
    formula = FORMULA.format(
        version=version,
        repo=REPO,
        # The command-only tarballs hold loomfox at the top, as the Linux one does once Homebrew
        # strips its folder, so one name serves both; the app zip keeps it inside the bundle.
        install='"loomfox"' if path == "loomfox" else f'OS.mac? ? "{path}" : "loomfox"',
        linux=linux,
        **{f"file_{a}": files[a] for a in ARCHS},
        **{f"sha_{a}": sums[files[a]] for a in ARCHS},
    )
    changed = False
    for rel, text in (("Casks/loomfox.rb", cask), ("Formula/loomfox-cli.rb", formula)):
        target = ROOT / rel
        if not target.exists() or target.read_text() != text:
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_text(text)
            changed = True
    print(f"loomfox {version}: " + ("updated" if changed else "unchanged"))


if __name__ == "__main__":
    main()
