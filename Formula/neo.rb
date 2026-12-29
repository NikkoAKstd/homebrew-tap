# Écrite par scripts/homebrew-formula.sh de neo à chaque version stable : ne pas modifier à la main.
class Neo < Formula
  desc "Self-hosted AI agent with a web interface and a command line"
  homepage "https://github.com/NikkoAKstd/neo"
  version "1.22.0"
  license "MIT"
  depends_on :macos

  on_arm do
    url "https://github.com/NikkoAKstd/neo/releases/download/v1.22.0/neo-v1.22.0-aarch64-macos.tar.gz"
    sha256 "6b4fbf3c04c551584d7298e038b73b39c50677a6a4f94f1254d2ba1d3cd156a4"
  end
  on_intel do
    url "https://github.com/NikkoAKstd/neo/releases/download/v1.22.0/neo-v1.22.0-x86_64-macos.tar.gz"
    sha256 "ecf1546980396a3ceb98e5732a5417f1eb64970162f82825a70c915c855ecf2a"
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
