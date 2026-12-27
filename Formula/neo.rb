# Écrite par scripts/homebrew-formula.sh de neo à chaque version stable : ne pas modifier à la main.
class Neo < Formula
  desc "Self-hosted AI agent with a web interface and a command line"
  homepage "https://github.com/NikkoAKstd/neo"
  version "1.18.0"
  license "MIT"
  depends_on :macos

  on_arm do
    url "https://github.com/NikkoAKstd/neo/releases/download/v1.18.0/neo-v1.18.0-aarch64-macos.tar.gz"
    sha256 "40c8f56ab7a45a323b4384205ffa99bd3de35f4267b74ad68a77499dcab2f271"
  end
  on_intel do
    url "https://github.com/NikkoAKstd/neo/releases/download/v1.18.0/neo-v1.18.0-x86_64-macos.tar.gz"
    sha256 "7018d38f7a778f9d796cf6e1c0d74783223ef663db125535e4c64a5c7149837a"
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
