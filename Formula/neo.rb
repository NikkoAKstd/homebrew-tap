# Écrite par scripts/homebrew-formula.sh de neo à chaque version stable : ne pas modifier à la main.
class Neo < Formula
  desc "Self-hosted AI agent with a web interface and a command line"
  homepage "https://github.com/NikkoAKstd/neo"
  version "1.17.0"
  license "MIT"
  depends_on :macos

  on_arm do
    url "https://github.com/NikkoAKstd/neo/releases/download/v1.17.0/neo-v1.17.0-aarch64-macos.tar.gz"
    sha256 "17bcdb3badf36b382a1c73b7667b82c7b36dc9e2207455ff6f31a3574aeeb227"
  end
  on_intel do
    url "https://github.com/NikkoAKstd/neo/releases/download/v1.17.0/neo-v1.17.0-x86_64-macos.tar.gz"
    sha256 "bbdfc8d0d067d7ca5402810c993034c19acad9fdce5fef02b33e9bda635b6f46"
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
