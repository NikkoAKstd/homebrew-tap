# Écrite par scripts/homebrew-formula.sh de neo à chaque version stable : ne pas modifier à la main.
class Neo < Formula
  desc "Self-hosted AI agent with a web interface and a command line"
  homepage "https://github.com/NikkoAKstd/neo"
  version "1.15.0"
  license "MIT"
  depends_on :macos

  on_arm do
    url "https://github.com/NikkoAKstd/neo/releases/download/v1.15.0/neo-v1.15.0-aarch64-macos.tar.gz"
    sha256 "bd452f07c8c4ae7b5dd845b890bf23de38317d4917c3bd6917072d9c1e3c6190"
  end
  on_intel do
    url "https://github.com/NikkoAKstd/neo/releases/download/v1.15.0/neo-v1.15.0-x86_64-macos.tar.gz"
    sha256 "da431c3e4a843f3db66c240a5dc262c48f60abab2711c1841aadeacc741c0cc9"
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
