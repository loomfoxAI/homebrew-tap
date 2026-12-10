cask "loomfox" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.1"
  sha256 arm:   "bfc2c61cc56bedf1aa9a3c9bb130ffcb263058d417370ad30ca3f48ffe1a7336",
         intel: "390ccebe13f410828ba5bb8cafa49edea1603ae96bb8d1bc54489b2dc725a5f8"

  url "https://github.com/loomfoxAI/loomfox/releases/download/v#{version}/Loomfox-#{version}-macos-#{arch}.zip",
      verified: "github.com/loomfoxAI/loomfox/"
  name "Loomfox"
  desc "Run teams of AI bots on Claude Code, Codex and other coding agents"
  homepage "https://loomfox.si/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Loomfox.app"
  binary "#{appdir}/Loomfox.app/Contents/Resources/bin/loomfox"

  uninstall quit: "si.loomfox.app"

  # Your companies, workers and projects in ~/loomfox are never touched.
  zap trash: [
    "~/Library/Application Support/Loomfox",
    "~/Library/Preferences/si.loomfox.app.plist",
    "~/Library/Saved Application State/si.loomfox.app.savedState",
  ]
end
