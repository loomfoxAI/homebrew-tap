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
      url "https://github.com/loomfoxAI/loomfox/releases/download/v0.1.8/loomfox-cli-0.1.8-macos-arm64.tar.gz"
      sha256 "7275abe9848dee98ff0190011e673a0f3b87cdea742382467a261c314743afbb"
    end
    on_intel do
      url "https://github.com/loomfoxAI/loomfox/releases/download/v0.1.8/loomfox-cli-0.1.8-macos-x86_64.tar.gz"
      sha256 "0141320d6364e800057db67e640c9fc100313f341ccde68d65996049ac0769f9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loomfoxAI/loomfox/releases/download/v0.1.8/Loomfox-0.1.8-linux-x86_64.tar.gz"
      sha256 "13e079aade99c558374e1c12f4889a9d4da150a513afa4e587130836fc5bd0b7"
    end
  end

  def install
    bin.install "loomfox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/loomfox --version")
  end
end
