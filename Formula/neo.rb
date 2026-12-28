# Écrite par scripts/homebrew-formula.sh de neo à chaque version stable : ne pas modifier à la main.
class Neo < Formula
  desc "Self-hosted AI agent with a web interface and a command line"
  homepage "https://github.com/NikkoAKstd/neo"
  version "1.20.0"
  license "MIT"
  depends_on :macos

  on_arm do
    url "https://github.com/NikkoAKstd/neo/releases/download/v1.20.0/neo-v1.20.0-aarch64-macos.tar.gz"
    sha256 "27b3a32ceed18c098e2fc3229c5a331d9596f10d449b961f442d6ee57a18aad4"
  end
  on_intel do
    url "https://github.com/NikkoAKstd/neo/releases/download/v1.20.0/neo-v1.20.0-x86_64-macos.tar.gz"
    sha256 "f8bdd05a9f1ec8fe8d12398ee148b92541640472ff411aa768d991cd56256168"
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
