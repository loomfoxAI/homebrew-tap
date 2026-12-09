# Loomfox for Homebrew

[Loomfox](https://loomfox.si) runs teams of AI coding agents from one desktop app.

```sh
brew install --cask loomfoxAI/tap/loomfox      # the Mac app, and its loomfox command
brew install loomfoxAI/tap/loomfox-cli         # only the loomfox command (macOS, or Linux on x86_64)
```

Install one or the other: both put `loomfox` in Homebrew's `bin`. The app is signed with a
Developer ID and notarized by Apple. Uninstalling never touches your companies and projects in
`~/loomfox`.

## How this tap is kept up to date

Every hour, the `bump` workflow reads the latest
[Loomfox release](https://github.com/loomfoxAI/loomfox/releases), rewrites the cask and the
formula from its `SHA256SUMS` with `scripts/bump.py`, audits them, installs and tests them on
macOS, and pushes. Run it by hand from the Actions tab (optionally with a version), or locally:

```sh
scripts/bump.py 0.1.1
```

The `tests` workflow checks every push and pull request the same way, on macOS and Linux.
