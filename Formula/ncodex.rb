class Ncodex < Formula
  desc "Universal MCP bridge with Antigravity/Codex/Claude UI presets, Ctrl+K palette, Sculta 3D Studio, Swarm v3, and 12 languages"
  homepage "https://github.com/GhosTnever-lkm/ncodex"
  version "2.2.0"
  license "MIT"

  on_macos do
    url "https://github.com/GhosTnever-lkm/ncodex/releases/download/v2.2.0/ncodex-2.2.0-macos.tar.gz"
    sha256 "b81c2307d12d2e369cd38fb7e7b640462aa445df2b4bdc6ee2c130731c16ac54"
  end

  on_linux do
    url "https://github.com/GhosTnever-lkm/ncodex/releases/download/v2.2.0/ncodex-2.2.0-linux.tar.gz"
    sha256 "99555f23046a2106ce19f8a7ce0f04fb5f7f8217413051443a94482ae78a5998"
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
