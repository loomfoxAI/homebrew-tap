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
      url "https://github.com/loomfoxAI/loomfox/releases/download/v0.1.3/loomfox-cli-0.1.3-macos-arm64.tar.gz"
      sha256 "f2f30ea8e40da1128cd379ee6dd1057ad57aaebed248c5919a81636af18b341a"
    end
    on_intel do
      url "https://github.com/loomfoxAI/loomfox/releases/download/v0.1.3/loomfox-cli-0.1.3-macos-x86_64.tar.gz"
      sha256 "1b0858a9e55df9425118a638a0d2147ba3d488ec5c6443f96491730fdef373fd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loomfoxAI/loomfox/releases/download/v0.1.3/Loomfox-0.1.3-linux-x86_64.tar.gz"
      sha256 "a6592ab1b0889355bb1e4381440614c21fc02cc8a7d205317198f7223fa4a791"
    end
  end

  def install
    bin.install "loomfox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/loomfox --version")
  end
end
