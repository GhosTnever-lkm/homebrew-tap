class Ncodex < Formula
  desc "Universal MCP bridge connecting any AI client to your PC with Swarm 2.0 and 12-language UI"
  homepage "https://github.com/GhosTnever-lkm/ncodex"
  version "2.0.0"
  license "MIT"

  on_macos do
    url "https://github.com/GhosTnever-lkm/ncodex/releases/download/v2.0.0/ncodex-2.0.0-macos.tar.gz"
    sha256 "ea899b1621f05c2dd9fb70556700f55433973b243d3ecc5e441d2f3348bac64b"
  end

  on_linux do
    url "https://github.com/GhosTnever-lkm/ncodex/releases/download/v2.0.0/ncodex-2.0.0-linux.tar.gz"
    sha256 "eb49d6988b184a21b481363cc6b99bd3fe7dfbe6abd3dc73d5d8b23bce2155fc"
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
