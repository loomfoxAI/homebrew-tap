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
      url "https://github.com/loomfoxAI/loomfox/releases/download/v0.1.7/loomfox-cli-0.1.7-macos-arm64.tar.gz"
      sha256 "da1c8c293803922eddf2d159af741d5b92cfe022a4d74bd1e1f30d6091ce124a"
    end
    on_intel do
      url "https://github.com/loomfoxAI/loomfox/releases/download/v0.1.7/loomfox-cli-0.1.7-macos-x86_64.tar.gz"
      sha256 "d4e1975e715c07953b8d43f8efc1db948d9cb0008965131f3da08fadd1d3d882"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loomfoxAI/loomfox/releases/download/v0.1.7/Loomfox-0.1.7-linux-x86_64.tar.gz"
      sha256 "75c744a65d6fba64f338869aa9ef0acc32082ab9151ca5f79b39a0366af3f0b6"
    end
  end

  def install
    bin.install "loomfox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/loomfox --version")
  end
end
