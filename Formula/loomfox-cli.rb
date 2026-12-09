class LoomfoxCli < Formula
  desc "Command-line tool for Loomfox: companies, workers, tasks and agents"
  homepage "https://loomfox.si/"
  version "0.1.1"
  license any_of: ["MIT", "Apache-2.0"]

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/loomfoxAI/loomfox/releases/download/v0.1.1/Loomfox-0.1.1-macos-arm64.zip"
      sha256 "bfc2c61cc56bedf1aa9a3c9bb130ffcb263058d417370ad30ca3f48ffe1a7336"
    end
    on_intel do
      url "https://github.com/loomfoxAI/loomfox/releases/download/v0.1.1/Loomfox-0.1.1-macos-x86_64.zip"
      sha256 "390ccebe13f410828ba5bb8cafa49edea1603ae96bb8d1bc54489b2dc725a5f8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/loomfoxAI/loomfox/releases/download/v0.1.1/Loomfox-0.1.1-linux-x86_64.tar.gz"
      sha256 "4826fa4042acafde61ace8a1dd9d8e9121aef4ffe496370ef5863a667d653b8b"
    end
  end

  def install
    bin.install OS.mac? ? "Contents/Resources/bin/loomfox" : "loomfox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/loomfox --version")
  end
end
