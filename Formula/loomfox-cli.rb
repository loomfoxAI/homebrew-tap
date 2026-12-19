class LoomfoxCli < Formula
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
      url "https://github.com/loomfoxAI/loomfox/releases/download/v0.1.6/loomfox-cli-0.1.6-macos-arm64.tar.gz"
      sha256 "cd93097450c3cbac0c031bdff15be87739a5f1b9326689df79459e654ce98ac7"
    end
    on_intel do
      url "https://github.com/loomfoxAI/loomfox/releases/download/v0.1.6/loomfox-cli-0.1.6-macos-x86_64.tar.gz"
      sha256 "96bbbb99cb5cfd600fbb5ef8c270836a19bd89c37ebf90a3417355c6269c5a4e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loomfoxAI/loomfox/releases/download/v0.1.6/Loomfox-0.1.6-linux-x86_64.tar.gz"
      sha256 "f58da514c4aac198de1463534d66d0f7489fc0f6291d2e98bec19b98ca91e71a"
    end
  end

  def install
    bin.install "loomfox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/loomfox --version")
  end
end
