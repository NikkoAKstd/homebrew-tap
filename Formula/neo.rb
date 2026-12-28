# Écrite par scripts/homebrew-formula.sh de neo à chaque version stable : ne pas modifier à la main.
class Neo < Formula
  desc "Self-hosted AI agent with a web interface and a command line"
  homepage "https://github.com/NikkoAKstd/neo"
  version "1.21.0"
  license "MIT"
  depends_on :macos

  on_arm do
    url "https://github.com/NikkoAKstd/neo/releases/download/v1.21.0/neo-v1.21.0-aarch64-macos.tar.gz"
    sha256 "21e0dde5bec4227a795ed1772734c25050c7de2a18781602d80f642f06c74c17"
  end
  on_intel do
    url "https://github.com/NikkoAKstd/neo/releases/download/v1.21.0/neo-v1.21.0-x86_64-macos.tar.gz"
    sha256 "42c43b11028cab1c34b84d275da22e8c5d4c6f0e8fa8ff642d70b80f9172f050"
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
