cask "loomfox" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.0"
  sha256 arm:   "f1162c4306a721c418cac713ed2ec2052a00c62bd80e40661d494defe723bd83",
         intel: "9106dbd6bddc471e5d0bec7ef0bf699ab219d6222a77836abc717cbff82a2655"

  url "https://github.com/loomfoxAI/loomfox/releases/download/v#{version}/Loomfox-#{version}-macos-#{arch}.zip",
      verified: "github.com/loomfoxAI/loomfox/"
  name "Loomfox"
  desc "Run teams of AI coding agents from one desktop app"
  homepage "https://loomfox.si/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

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
