class Wakapod < Formula
  desc "Terminal client for Wakapod"
  homepage "https://github.com/jeremieb/wakapod-terminal"
  version "0.1.21"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jeremieb/homebrew-wakapod/releases/download/v0.1.21/wakapod-0.1.21-aarch64-apple-darwin.tar.gz"
      sha256 "bdb29d1fc6690bd993883a0a22624980952c3e7c57dc4e433a1316ef67d60e6b"
    else
      url "https://github.com/jeremieb/homebrew-wakapod/releases/download/v0.1.21/wakapod-0.1.21-x86_64-apple-darwin.tar.gz"
      sha256 "e13615176309a40b1aa4665c3ee679e1a177975b4543a5549fde4ec0e4cc2b62"
    end
  end

  def install
    bin.install "wakapod"
    doc.install "NOTICE"
  end

  def caveats
    <<~EOS
      For Opus playback, install the optional fallback player:
        brew install mpv
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wakapod --version")
  end
end
