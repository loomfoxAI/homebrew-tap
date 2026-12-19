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
      url "https://github.com/loomfoxAI/loomfox/releases/download/v0.1.5/loomfox-cli-0.1.5-macos-arm64.tar.gz"
      sha256 "d62adcf8c8e074b829bedd8bf1be4650aa87f32a1480172fd11cfa242fdca7b4"
    end
    on_intel do
      url "https://github.com/loomfoxAI/loomfox/releases/download/v0.1.5/loomfox-cli-0.1.5-macos-x86_64.tar.gz"
      sha256 "64208d2944d119705e76be7c5326df7444e8a6e6f6d3066071265f35a13ed357"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loomfoxAI/loomfox/releases/download/v0.1.5/Loomfox-0.1.5-linux-x86_64.tar.gz"
      sha256 "c3d5dbbd2653ffbc83a079aff9855bb1c2b89556e85134b9965abf96c02873fb"
    end
  end

  def install
    bin.install "loomfox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/loomfox --version")
  end
end
