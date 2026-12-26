# Écrite par scripts/homebrew-formula.sh de neo à chaque version stable : ne pas modifier à la main.
class Neo < Formula
  desc "Self-hosted AI agent with a web interface and a command line"
  homepage "https://github.com/NikkoAKstd/neo"
  version "1.16.0"
  license "MIT"
  depends_on :macos

  on_arm do
    url "https://github.com/NikkoAKstd/neo/releases/download/v1.16.0/neo-v1.16.0-aarch64-macos.tar.gz"
    sha256 "3dfcd675870a736627037260a794ece0aec64205ec04e9c935eb1ffc8009f910"
  end
  on_intel do
    url "https://github.com/NikkoAKstd/neo/releases/download/v1.16.0/neo-v1.16.0-x86_64-macos.tar.gz"
    sha256 "c53e7f0aa1e00ddefd7f01450a1a6f90e734eba35272a98c73c57d678f1a02ee"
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
