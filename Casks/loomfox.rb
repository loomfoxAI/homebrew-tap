cask "loomfox" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.5"
  sha256 arm:   "6131981733d8c72be6c5365a414dc32a40bc5ed053812fc3d469e8459ec16272",
         intel: "d743a7c8e7266ce123b8d3382c3fe8472d65131b538eed3d11959192df923a3c"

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
