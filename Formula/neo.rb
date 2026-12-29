# Écrite par scripts/homebrew-formula.sh de neo à chaque version stable : ne pas modifier à la main.
class Neo < Formula
  desc "Self-hosted AI agent with a web interface and a command line"
  homepage "https://github.com/NikkoAKstd/neo"
  version "1.21.1"
  license "MIT"
  depends_on :macos

  on_arm do
    url "https://github.com/NikkoAKstd/neo/releases/download/v1.21.1/neo-v1.21.1-aarch64-macos.tar.gz"
    sha256 "0d3eb245ebe6fa67d3f4848f3ed374feaacf3a3b15e14472e8bd0412727bd54e"
  end
  on_intel do
    url "https://github.com/NikkoAKstd/neo/releases/download/v1.21.1/neo-v1.21.1-x86_64-macos.tar.gz"
    sha256 "f90d7dd5174de53f75a7a096ee52f0273aafbae90bbbe8cb0f1371c067342eb0"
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
