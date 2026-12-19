cask "loomfox" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.6"
  sha256 arm:   "49b5814b80c9039717d741c5ad8be005dafe1e8693ccb4633fd89eac2f047d8e",
         intel: "1fc5aeceec0a24372653e4ac4ffaaa5baa49122284a32e8b6fe2cfbe8ffb869d"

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
