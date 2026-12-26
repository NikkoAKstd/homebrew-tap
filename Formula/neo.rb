# Écrite par scripts/homebrew-formula.sh de neo à chaque version stable : ne pas modifier à la main.
class Neo < Formula
  desc "Self-hosted AI agent with a web interface and a command line"
  homepage "https://github.com/NikkoAKstd/neo"
  version "1.16.1"
  license "MIT"
  depends_on :macos

  on_arm do
    url "https://github.com/NikkoAKstd/neo/releases/download/v1.16.1/neo-v1.16.1-aarch64-macos.tar.gz"
    sha256 "6ff148796ce24e3f5c2e78065df98335e70ba0d3d5e2659d914697797b80992d"
  end
  on_intel do
    url "https://github.com/NikkoAKstd/neo/releases/download/v1.16.1/neo-v1.16.1-x86_64-macos.tar.gz"
    sha256 "c093c21a1b0b1b9c41f0d7f4b9c391142e14aef723f14ed1d1a2ba82a4d4c4ba"
  end

  def install
    bin.install "bin/neo"
    libexec.install "bin/neo-server"
    pkgshare.install "web"
    # Le serveur trouve l'interface web sans réglage ; NEO_WEB_DIR reste prioritaire.
    (bin/"neo-server").write_env_script libexec/"neo-server", NEO_WEB_DIR: "\${NEO_WEB_DIR:-#{opt_pkgshare}/web}"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/neo --version")
  end
end
