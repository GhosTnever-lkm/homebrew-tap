class Ncodex < Formula
  desc "Universal MCP bridge connecting any AI client to your PC with Swarm v3, Sculta 3D/CAD v2, and 12-language UI"
  homepage "https://github.com/GhosTnever-lkm/ncodex"
  version "2.1.0"
  license "MIT"

  on_macos do
    url "https://github.com/GhosTnever-lkm/ncodex/releases/download/v2.1.0/ncodex-2.1.0-macos.tar.gz"
    sha256 "57fad1b7d143ca83d7a14540487566d6e5c44d5061f92b261bc1974f96b32b62"
  end

  on_linux do
    url "https://github.com/GhosTnever-lkm/ncodex/releases/download/v2.1.0/ncodex-2.1.0-linux.tar.gz"
    sha256 "8695291527e995e781b70237f154a2ed5ad22d4bdae6556922acbfdd9cb3b61c"
  end

  depends_on "python@3.12"
  depends_on "ripgrep" => :recommended
  depends_on "cloudflared" => :recommended

  def install
    libexec.install "app"
    doc.install "README.md", "README.ru.md", "LICENSE", "CHANGELOG.md"
    (bin/"ncodex").write <<~EOS
      #!/usr/bin/env bash
      exec "#{Formula["python@3.12"].opt_bin}/python3.12" "#{libexec}/app/ncodex.py" "$@"
    EOS
    chmod 0755, bin/"ncodex"
  end

  def caveats
    <<~EOS
      Quick start:
        ncodex gui        # open local panel
        ncodex setup      # interactive configuration wizard
        ncodex enable     # run in background (launchd on macOS / systemd on Linux)
    EOS
  end

  test do
    assert_match "ncodex", shell_output("#{bin}/ncodex --help")
  end
end
