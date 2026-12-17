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
      url "https://github.com/loomfoxAI/loomfox/releases/download/v0.1.4/loomfox-cli-0.1.4-macos-arm64.tar.gz"
      sha256 "adb5f43077f6a9fdc871ee0cd6d5e5fe530446f7072ab172a16a7301f57f41d7"
    end
    on_intel do
      url "https://github.com/loomfoxAI/loomfox/releases/download/v0.1.4/loomfox-cli-0.1.4-macos-x86_64.tar.gz"
      sha256 "4fc0cb9905ec07c8a58322cbde233df5d5fb1e6006c277a3dda03d328399d507"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loomfoxAI/loomfox/releases/download/v0.1.4/Loomfox-0.1.4-linux-x86_64.tar.gz"
      sha256 "01e9e205fa3b384ba088632da38a6339b688b2274a855f02bac882f329a54ece"
    end
  end

  def install
    bin.install "loomfox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/loomfox --version")
  end
end
