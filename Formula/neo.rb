# Écrite par scripts/homebrew-formula.sh de neo à chaque version stable : ne pas modifier à la main.
class Neo < Formula
  desc "Self-hosted AI agent with a web interface and a command line"
  homepage "https://github.com/NikkoAKstd/neo"
  version "1.19.0"
  license "MIT"
  depends_on :macos

  on_arm do
    url "https://github.com/NikkoAKstd/neo/releases/download/v1.19.0/neo-v1.19.0-aarch64-macos.tar.gz"
    sha256 "b976a789e69dc349fd9b64856452796b62b3795c78239fb43be7f4c6adfe1001"
  end
  on_intel do
    url "https://github.com/NikkoAKstd/neo/releases/download/v1.19.0/neo-v1.19.0-x86_64-macos.tar.gz"
    sha256 "0ea281aac519fdf0245d7f0442e5816dbdf41042f4092094d3db537dfa41a7f4"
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
