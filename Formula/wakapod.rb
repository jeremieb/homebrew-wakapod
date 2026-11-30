class Wakapod < Formula
  desc "Terminal client for Wakapod"
  homepage "https://github.com/jeremieb/wakapod-terminal"
  version "0.1.18"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jeremieb/homebrew-wakapod/releases/download/v0.1.18/wakapod-0.1.18-aarch64-apple-darwin.tar.gz"
      sha256 "9255a6fd6ecb0290b3246b7f3b94573b0a7ef5ad79f99d997abdfe9ff35eb97a"
    else
      url "https://github.com/jeremieb/homebrew-wakapod/releases/download/v0.1.18/wakapod-0.1.18-x86_64-apple-darwin.tar.gz"
      sha256 "89d063839440a16d6161089d4c45f58c964c919e2ae698083e4f49e6bb04db99"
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
