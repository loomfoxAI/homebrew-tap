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
      url "https://github.com/loomfoxAI/loomfox/releases/download/v0.1.2/loomfox-cli-0.1.2-macos-arm64.tar.gz"
      sha256 "270f96bc92b91356242b5e7e205e6dd59a4b57dece3d8daeae9d407317a78da9"
    end
    on_intel do
      url "https://github.com/loomfoxAI/loomfox/releases/download/v0.1.2/loomfox-cli-0.1.2-macos-x86_64.tar.gz"
      sha256 "493e76326c80c6ffd0a571ce0f6dd87e227a28bce3fa21ec34c5baa4205ddce2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loomfoxAI/loomfox/releases/download/v0.1.2/Loomfox-0.1.2-linux-x86_64.tar.gz"
      sha256 "a0b23e0d6be8f2b87ee4680a903a840446495b48c57abfb91ee3b216af64884a"
    end
  end

  def install
    bin.install "loomfox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/loomfox --version")
  end
end
