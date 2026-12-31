# Écrite par scripts/homebrew-formula.sh de neo à chaque version stable : ne pas modifier à la main.
class Neo < Formula
  desc "Self-hosted AI agent with a web interface and a command line"
  homepage "https://github.com/NikkoAKstd/neo"
  version "1.23.0"
  license "MIT"
  depends_on :macos

  on_arm do
    url "https://github.com/NikkoAKstd/neo/releases/download/v1.23.0/neo-v1.23.0-aarch64-macos.tar.gz"
    sha256 "f64add4097fadf37cfba8c325f92c84ece7aae8af6d9db1affceec13319f9283"
  end
  on_intel do
    url "https://github.com/NikkoAKstd/neo/releases/download/v1.23.0/neo-v1.23.0-x86_64-macos.tar.gz"
    sha256 "b9df79f83456e556b03cfbe5089e075b102bbbd28e420915da5531835e351b02"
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
