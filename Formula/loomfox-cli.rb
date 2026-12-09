class LoomfoxCli < Formula
  desc "Command-line tool for Loomfox: companies, workers, tasks and agents"
  homepage "https://loomfox.si/"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  livecheck do
    url "https://github.com/loomfoxAI/loomfox"
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/loomfoxAI/loomfox/releases/download/v0.1.0/Loomfox-0.1.0-macos-arm64.zip"
      sha256 "f1162c4306a721c418cac713ed2ec2052a00c62bd80e40661d494defe723bd83"
    end
    on_intel do
      url "https://github.com/loomfoxAI/loomfox/releases/download/v0.1.0/Loomfox-0.1.0-macos-x86_64.zip"
      sha256 "9106dbd6bddc471e5d0bec7ef0bf699ab219d6222a77836abc717cbff82a2655"
    end
  end

  depends_on macos: :ventura

  def install
    bin.install "Contents/Resources/bin/loomfox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/loomfox --version")
  end
end
