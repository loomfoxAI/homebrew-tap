cask "loomfox" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.2"
  sha256 arm:   "61f3efab044fc76a80c636458e86a6c96910b6b900779f06d379ea3fc84972e4",
         intel: "fce5f78057ee4f3b2de95b464a5bbd4f296c65f1f02447dbfc2d637d9f51b290"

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
